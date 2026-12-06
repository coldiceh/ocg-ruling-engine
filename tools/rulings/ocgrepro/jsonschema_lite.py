"""Minimal JSON Schema validator for the subset used in schema/*.json.

Supported: type, enum, const, properties, required, additionalProperties (false),
patternProperties, items, minItems, maxItems, minimum, maximum, maxLength, pattern,
anyOf, $ref (local "#/$defs/..."). Anything else in a schema is an error, so the
schema files cannot silently use a keyword this validator ignores.
"""
import json
import os
import re

_KNOWN = {"$schema", "$id", "$defs", "$ref", "title", "description", "type", "enum", "const", "properties",
          "required", "additionalProperties", "patternProperties", "items", "minItems", "maxItems",
          "minimum", "maximum", "maxLength", "pattern", "anyOf"}

_TYPES = {
    "object": lambda v: isinstance(v, dict),
    "array": lambda v: isinstance(v, list),
    "string": lambda v: isinstance(v, str),
    "integer": lambda v: isinstance(v, int) and not isinstance(v, bool),
    "number": lambda v: isinstance(v, (int, float)) and not isinstance(v, bool),
    "boolean": lambda v: isinstance(v, bool),
    "null": lambda v: v is None,
}


class SchemaError(Exception):
    pass


def load(name):
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "..", "schema", name), encoding="utf-8") as f:
        return json.load(f)


def _same(a, b):
    return type(a) is type(b) and a == b


def validate(instance, schema):
    """Return a list of error strings (empty = valid)."""
    errors = []
    _check(instance, schema, schema, "$", errors)
    return errors


def _check(v, s, root, path, errors):
    unknown = set(s) - _KNOWN
    if unknown:
        raise SchemaError(f"unsupported schema keywords at {path}: {sorted(unknown)}")
    if "$ref" in s:
        ref = s["$ref"]
        if not ref.startswith("#/$defs/"):
            raise SchemaError(f"unsupported $ref {ref}")
        _check(v, root["$defs"][ref[len("#/$defs/"):]], root, path, errors)
        return
    if "anyOf" in s:
        for sub in s["anyOf"]:
            e = []
            _check(v, sub, root, path, e)
            if not e:
                break
        else:
            errors.append(f"{path}: does not match any allowed form")
            return
    if "type" in s:
        types = s["type"] if isinstance(s["type"], list) else [s["type"]]
        if not any(_TYPES[t](v) for t in types):
            errors.append(f"{path}: expected {'/'.join(types)}")
            return
    if "const" in s and not _same(v, s["const"]):
        errors.append(f"{path}: must be {s['const']!r}")
    if "enum" in s and not any(_same(v, e) for e in s["enum"]):
        errors.append(f"{path}: must be one of {s['enum']}")
    if isinstance(v, (int, float)) and not isinstance(v, bool):
        if "minimum" in s and v < s["minimum"]:
            errors.append(f"{path}: below minimum {s['minimum']}")
        if "maximum" in s and v > s["maximum"]:
            errors.append(f"{path}: above maximum {s['maximum']}")
    if isinstance(v, str):
        if "maxLength" in s and len(v) > s["maxLength"]:
            errors.append(f"{path}: longer than {s['maxLength']}")
        if "pattern" in s and not re.search(s["pattern"], v):
            errors.append(f"{path}: does not match {s['pattern']}")
    if isinstance(v, list):
        if "minItems" in s and len(v) < s["minItems"]:
            errors.append(f"{path}: fewer than {s['minItems']} items")
        if "maxItems" in s and len(v) > s["maxItems"]:
            errors.append(f"{path}: more than {s['maxItems']} items")
        if "items" in s:
            for i, item in enumerate(v):
                _check(item, s["items"], root, f"{path}[{i}]", errors)
    if isinstance(v, dict) and (s.get("type") == "object" or "properties" in s):
        props = s.get("properties", {})
        pats = s.get("patternProperties", {})
        for k in s.get("required", []):
            if k not in v:
                errors.append(f"{path}: missing '{k}'")
        for k, item in v.items():
            if k in props:
                _check(item, props[k], root, f"{path}.{k}", errors)
                continue
            matched = False
            for pat, sub in pats.items():
                if re.search(pat, k):
                    matched = True
                    _check(item, sub, root, f"{path}.{k}", errors)
            if not matched and s.get("additionalProperties", True) is False:
                errors.append(f"{path}: unexpected key '{k}'")
