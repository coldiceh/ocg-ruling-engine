/*
 * effect.h
 *
 *  Created on: 2010-3-13
 *      Author: Argon
 */

#ifndef EFFECT_H_
#define EFFECT_H_

#include "common.h"
#include "effectset.h"
#include "interpreter.h"
#include <vector>
#include <map>
#include <unordered_set>

class card;
class duel;
class group;
class effect;
struct chain;
struct tevent;
enum effect_flag : uint64_t;
enum effect_flag2 : uint64_t;
enum effect_category :uint64_t;
enum code_type : int32_t;

bool is_continuous_event(uint32_t code);
// added by this fixed engine (second flag word): a single effect given to a monster as part of its Special Summon
// ("Special Summon this card as a Level 3 monster", "the monster Special Summoned by this effect becomes a Zombie"):
// it is applied like the monster's own effects, before the effects that were already applying when it came to the field
constexpr uint64_t EFFECT_FLAG2_SPSUMMON_BASE = 0x02000000;

class effect {
public:
	int32_t ref_handle{ 0 };
	duel* pduel{ nullptr };
	card* owner{ nullptr };
	card* handler{ nullptr };
	uint8_t effect_owner{ PLAYER_NONE };
	uint32_t description{ 0 };
	uint32_t code{ 0 };
	uint32_t id{ 0 };
	uint32_t type{ 0 };
	uint16_t copy_id{ 0 };
	uint16_t range{ 0 };
	uint16_t s_range{ 0 };
	uint16_t o_range{ 0 };
	uint8_t count_limit{ 0 };	//left count of activation
	uint8_t count_limit_max{ 0 };	//max count of activation
	uint16_t status{ 0 };
	int32_t reset_count{ 0 };
	uint32_t reset_flag{ 0 };
	uint32_t count_code{ 0 };
	uint64_t category{ 0 };
	uint64_t flag[2]{};
	uint32_t hint_timing[2]{};
	uint32_t card_type{ 0 };
	uint32_t active_type{ 0 };
	uint16_t active_location{ 0 };
	uint16_t active_sequence{ 0 };
	card* active_handler{ nullptr };
	card* last_handler{ nullptr };
	std::vector<lua_Integer> label;
	int32_t label_object{ 0 };
	int32_t condition{ 0 };
	int32_t cost{ 0 };
	int32_t target{ 0 };
	int32_t value{ 0 };
	int32_t operation{ 0 };
	uint8_t cost_checked{ FALSE };
	effect_set required_handorset_effects;
	LuaParamType object_type{ PARAM_TYPE_INT };
	uint8_t condition_lapsed{ FALSE };	// EFFECT_FLAG2_CONDITION_TIMESTAMP: its condition stopped holding while the card was on the field

	explicit effect(duel* pd);
	~effect() = default;

	int32_t is_disable_related() const;
	int32_t is_self_destroy_related() const;
	int32_t is_can_be_forbidden() const;
	int32_t is_available(int32_t neglect_disabled = FALSE);
	int32_t limit_counter_is_available();
	int32_t is_single_ready();
	int32_t check_count_limit(uint8_t playerid);
	int32_t get_required_handorset_effects(effect_set* eset, uint8_t playerid, const tevent& e, int32_t neglect_loc = FALSE);
	int32_t is_activateable(uint8_t playerid, const tevent &e, int32_t neglect_cond = FALSE, int32_t neglect_cost = FALSE, int32_t neglect_target = FALSE, int32_t neglect_loc = FALSE, int32_t neglect_faceup = FALSE);
	int32_t is_action_check(uint8_t playerid);
	int32_t is_activate_ready(effect* reason_effect, uint8_t playerid, const tevent& e, int32_t neglect_cond = FALSE, int32_t neglect_cost = FALSE, int32_t neglect_target = FALSE);
	int32_t is_activate_ready(uint8_t playerid, const tevent& e, int32_t neglect_cond = FALSE, int32_t neglect_cost = FALSE, int32_t neglect_target = FALSE);
	int32_t is_condition_check(uint8_t playerid, const tevent& e);
	int32_t is_activate_check(uint8_t playerid, const tevent& e, int32_t neglect_cond = FALSE, int32_t neglect_cost = FALSE, int32_t neglect_target = FALSE);
	int32_t is_target(card* pcard);
	int32_t is_fit_target_function(card* pcard);
	int32_t is_target_player(uint8_t playerid);
	int32_t is_player_effect_target(card* pcard);
	int32_t is_immuned(card* pcard);
	int32_t is_chainable(uint8_t tp);
	int32_t is_hand_trigger() const;
	int32_t is_initial_single() const;
	int32_t is_monster_effect() const;
	int32_t reset(uint32_t reset_level, uint32_t reset_type);
	void dec_count(uint8_t playerid = PLAYER_NONE);
	void recharge();
	int32_t get_value(uint32_t extraargs = 0);
	int32_t get_value(card* pcard, uint32_t extraargs = 0);
	int32_t get_value(effect* peffect, uint32_t extraargs = 0);
	void get_value(uint32_t extraargs, std::vector<lua_Integer>& result);
	void get_value(card* pcard, uint32_t extraargs, std::vector<lua_Integer>& result);
	void get_value(effect* peffect, uint32_t extraargs, std::vector<lua_Integer>& result);
	int32_t get_integer_value();
	int32_t check_value_condition(uint32_t extraargs = 0);
	void* get_label_object();
	int32_t get_speed();
	effect* clone();
	card* get_owner() const;
	uint8_t get_owner_player() const;
	card* get_handler() const;
	uint8_t get_handler_player() const;
	int32_t in_range(card* pcard) const;
	int32_t in_range(const chain& ch) const;
	void set_activate_location();
	void set_active_type();
	uint32_t get_active_type(uint8_t uselast = TRUE);
	code_type get_code_type() const;

	bool is_flag(effect_flag x) const {
		return !!(flag[0] & x);
	}
	bool is_flag(effect_flag2 x) const {
		return !!(flag[1] & x);
	}
};

//status
#define EFFECT_STATUS_AVAILABLE	0x0001
//#define EFFECT_STATUS_ACTIVATED	0x0002
#define EFFECT_STATUS_SPSELF	0x0004
// rule: an effect that applies again after its negation ends keeps its original timestamp. This flag (second flag word) marks
// an effect whose condition only stands for "this effect is negated for the time being" (e.g. "the ① effect of this card is
// negated until your next Standby Phase"): when the condition holds again it resumes with its old timestamp (effect::is_available)
constexpr uint64_t EFFECT_FLAG2_NEGATION_CONDITION = 0x01000000;
// added by this fixed engine (second flag word): a card's own continuous effect with a condition (SINGLE_RANGE, initial)
// that counts as applied anew when its condition holds again after it stopped holding while the card was on the field
// (e.g. "while you control a Tuner, this card's Level becomes 5", "during the Damage Step, this card gains 400 ATK"):
// from then on it is ordered with the other effects by the time it applied again, not before all of them
constexpr uint64_t EFFECT_FLAG2_CONDITION_TIMESTAMP = 0x04000000;

#define EFFECT_COUNT_CODE_OATH	0x10000000U
#define EFFECT_COUNT_CODE_DUEL	0x20000000U
#define EFFECT_COUNT_CODE_CHAIN	0x40000000U
#define EFFECT_COUNT_CODE_SINGLE	0x1U

//========== Reset ==========
#define RESET_SELF_TURN		0x10000000
#define RESET_OPPO_TURN		0x20000000
#define RESET_PHASE			0x40000000
#define RESET_CHAIN			0x80000000
#define RESET_EVENT			0x1000
#define RESET_CARD			0x2000
#define RESET_CODE			0x4000
#define RESET_COPY			0x8000

#define RESET_DISABLE		0x00010000
#define RESET_TURN_SET		0x00020000
#define RESET_TOGRAVE		0x00040000
#define RESET_REMOVE		0x00080000
#define RESET_TEMP_REMOVE	0x00100000
#define RESET_TOHAND		0x00200000
#define RESET_TODECK		0x00400000
#define RESET_LEAVE			0x00800000
#define RESET_TOFIELD		0x01000000
#define RESET_CONTROL		0x02000000
#define RESET_OVERLAY		0x04000000
#define RESET_MSCHANGE		0x08000000

constexpr uint32_t RESETS_STANDARD = RESET_TOFIELD | RESET_LEAVE | RESET_TODECK | RESET_TOHAND | RESET_TEMP_REMOVE | RESET_REMOVE | RESET_TOGRAVE | RESET_TURN_SET;

//========== Types ==========
#define EFFECT_TYPE_SINGLE			0x0001	//
#define EFFECT_TYPE_FIELD			0x0002	//
#define EFFECT_TYPE_EQUIP			0x0004	//
#define EFFECT_TYPE_ACTIONS			0x0008	//
#define EFFECT_TYPE_ACTIVATE		0x0010	//
#define EFFECT_TYPE_FLIP			0x0020	//
#define EFFECT_TYPE_IGNITION		0x0040	//
#define EFFECT_TYPE_TRIGGER_O		0x0080	//
#define EFFECT_TYPE_QUICK_O			0x0100	//
#define EFFECT_TYPE_TRIGGER_F		0x0200	//
#define EFFECT_TYPE_QUICK_F			0x0400	//
#define EFFECT_TYPE_CONTINUOUS		0x0800	//
#define EFFECT_TYPE_XMATERIAL		0x1000	//
#define EFFECT_TYPE_GRANT			0x2000	//
#define EFFECT_TYPE_TARGET			0x4000	//

constexpr uint32_t EFFECT_TYPES_TRIGGER_LIKE = EFFECT_TYPE_ACTIVATE | EFFECT_TYPE_TRIGGER_O | EFFECT_TYPE_TRIGGER_F | EFFECT_TYPE_QUICK_O | EFFECT_TYPE_QUICK_F;
constexpr uint32_t EFFECT_TYPES_CHAIN_LINK = EFFECT_TYPES_TRIGGER_LIKE | EFFECT_TYPE_FLIP | EFFECT_TYPE_IGNITION;
// added by this fixed engine (second flag word): a delayed continuous effect (EFFECT_TYPE_CONTINUOUS + EFFECT_FLAG_DELAY) that
// also waits while a Normal Summon (including a Tribute Summon) is in progress: raised during the summon procedure (e.g. by the
// Tribute), it is applied when the summon succeeds, or after the chain that negated it has resolved
constexpr uint64_t EFFECT_FLAG2_DELAY_DURING_SUMMON = 0x00100000;

//========== Flags ==========
enum effect_flag : uint64_t {
	EFFECT_FLAG_INITIAL				= 0x0001,
	EFFECT_FLAG_FUNC_VALUE			= 0x0002,
	EFFECT_FLAG_COUNT_LIMIT			= 0x0004,
	EFFECT_FLAG_FIELD_ONLY			= 0x0008,
	EFFECT_FLAG_CARD_TARGET			= 0x0010,
	EFFECT_FLAG_IGNORE_RANGE		= 0x0020,
	EFFECT_FLAG_ABSOLUTE_TARGET		= 0x0040,
	EFFECT_FLAG_IGNORE_IMMUNE		= 0x0080,
	EFFECT_FLAG_SET_AVAILABLE		= 0x0100,
	EFFECT_FLAG_CANNOT_NEGATE		= 0x0200,
	EFFECT_FLAG_CANNOT_DISABLE		= 0x0400,
	EFFECT_FLAG_PLAYER_TARGET		= 0x0800,
	EFFECT_FLAG_BOTH_SIDE			= 0x1000,
	EFFECT_FLAG_COPY				= 0x2000,
	EFFECT_FLAG_DAMAGE_STEP			= 0x4000,
	EFFECT_FLAG_DAMAGE_CAL			= 0x8000,
	EFFECT_FLAG_DELAY				= 0x10000,
	EFFECT_FLAG_SINGLE_RANGE		= 0x20000,
	EFFECT_FLAG_UNCOPYABLE			= 0x40000,
	EFFECT_FLAG_OATH				= 0x80000,
	EFFECT_FLAG_SPSUM_PARAM			= 0x100000,
//	EFFECT_FLAG_REPEAT				= 0x200000,
	EFFECT_FLAG_NO_TURN_RESET		= 0x400000,
	EFFECT_FLAG_EVENT_PLAYER		= 0x800000,
	EFFECT_FLAG_OWNER_RELATE		= 0x1000000,
	EFFECT_FLAG_CANNOT_INACTIVATE	= 0x2000000,
	EFFECT_FLAG_CLIENT_HINT			= 0x4000000,
	EFFECT_FLAG_CONTINUOUS_TARGET	= 0x8000000,
	EFFECT_FLAG_LIMIT_ZONE			= 0x10000000,
	EFFECT_FLAG_ACTIVATE_CONDITION	= 0x20000000,
//	EFFECT_FLAG_CVAL_CHECK			= 0x40000000,
	EFFECT_FLAG_IMMEDIATELY_APPLY	= 0x80000000,
	EFFECT_FLAG_COIN				= 0x100000000,
	EFFECT_FLAG_DICE				= 0x200000000,
	EFFECT_FLAG_FUSION_SUMMON		= 0x400000000,
};
enum effect_flag2 : uint64_t {
	EFFECT_FLAG2_REPEAT_UPDATE			= 0x0001,
	EFFECT_FLAG2_SUMMON_SELF			= 0x20000000,	// a trigger effect activated in the hand that Normal Summons/Sets this card itself (counts like one that Special Summons it)
	EFFECT_FLAG2_COF					= 0x0002,
	EFFECT_FLAG2_WICKED					= 0x0004,
	EFFECT_FLAG2_OPTION					= 0x0008,
	// added by this fixed engine (a high bit, away from the ones upstream will use next): an EFFECT_MUST_USE_MZONE effect
	// that makes the player fill the Main Monster Zones in a fixed order (e.g. "the leftmost available zone first"),
	// so whether several monsters can be summoned together depends on the order they are put in
	EFFECT_FLAG2_MZONE_IN_ORDER			= 0x40000000,
};
// added by this fixed engine (second flag word): an effect registered to a player (Duel.RegisterEffect) that is not treated as
// activated in a location, in particular not where the card that created it is (official 9426): it has no activation location
constexpr uint64_t EFFECT_FLAG2_NO_ACTIVATION_LOCATION = 0x00000800;
constexpr effect_flag operator|(effect_flag flag1, effect_flag flag2) {
	return static_cast<effect_flag>(static_cast<uint64_t>(flag1) | static_cast<uint64_t>(flag2));
}
// added by this fixed engine (second flag word): a process that does not use a chain block (a continuous effect reacting to an event,
// or an EFFECT_SELF_DESTROY effect). When two or more such processes of one player apply at the same time, that player chooses the
// order they are applied in (official 10674, 6381); processes of different players keep the usual order
constexpr uint64_t EFFECT_FLAG2_CHOOSE_ORDER = 0x00001000;
constexpr uint64_t INTERNAL_FLAGS = EFFECT_FLAG_INITIAL | EFFECT_FLAG_COPY | EFFECT_FLAG_FUNC_VALUE | EFFECT_FLAG_COUNT_LIMIT | EFFECT_FLAG_FIELD_ONLY | EFFECT_FLAG_ABSOLUTE_TARGET;
// added by this fixed engine (second flag word, a high bit): a continuous effect reacting to EVENT_TOSS_DICE_NEGATE that tosses
// the dice again from the start ("re-roll"). It is decided before the other effects reacting to the same toss, whoever controls
// it; if it tosses again, the other effects react only to the new toss (the ones still pending for the old toss are not applied)
constexpr uint64_t EFFECT_FLAG2_RETOSS = 0x10000000;

//Category
enum effect_category : uint64_t {
	CATEGORY_DESTROY		= 0x1,
	CATEGORY_RELEASE		= 0x2,
	CATEGORY_REMOVE			= 0x4,
	CATEGORY_TOHAND			= 0x8,
	CATEGORY_TODECK			= 0x10,
	CATEGORY_TOGRAVE		= 0x20,
	CATEGORY_DECKDES		= 0x40,
	CATEGORY_HANDES			= 0x80,
	CATEGORY_SUMMON			= 0x100,
	CATEGORY_SPECIAL_SUMMON	= 0x200,
	CATEGORY_TOKEN			= 0x400,
	CATEGORY_GRAVE_ACTION	= 0x800,
	CATEGORY_POSITION		= 0x1000,
	CATEGORY_CONTROL		= 0x2000,
	CATEGORY_DISABLE		= 0x4000,
	CATEGORY_DISABLE_SUMMON = 0x8000,
	CATEGORY_DRAW			= 0x10000,
	CATEGORY_SEARCH			= 0x20000,
	CATEGORY_EQUIP			= 0x40000,
	CATEGORY_DAMAGE			= 0x80000,
	CATEGORY_RECOVER		= 0x100000,
	CATEGORY_ATKCHANGE		= 0x200000,
	CATEGORY_DEFCHANGE		= 0x400000,
	CATEGORY_COUNTER		= 0x800000,
	CATEGORY_COIN			= 0x1000000,
	CATEGORY_DICE			= 0x2000000,
	CATEGORY_LEAVE_GRAVE	= 0x4000000,
	CATEGORY_GRAVE_SPSUMMON = 0x8000000,
	CATEGORY_NEGATE			= 0x10000000,
	CATEGORY_ANNOUNCE		= 0x20000000,
	CATEGORY_FUSION_SUMMON	= 0x40000000,
	CATEGORY_TOEXTRA		= 0x80000000,
	CATEGORY_MSET			= 0x100000000,
	CATEGORY_SSET			= 0x200000000,
};

const std::map<uint64_t, uint64_t> category_checklist{
	{CATEGORY_COIN, EFFECT_FLAG_COIN},
	{CATEGORY_DICE, EFFECT_FLAG_DICE},
	{CATEGORY_FUSION_SUMMON, EFFECT_FLAG_FUSION_SUMMON},
};

//========== Codes ==========
#define EFFECT_IMMUNE_EFFECT			1	//
#define EFFECT_DISABLE					2	//
// rule: when two negation effects negate each other's cards, the one that is already applying is applied and the one that
// starts to apply later is negated. A card with this single effect takes part: a monster whose control changes starts to
// apply its effects anew, so if it has this effect and the EFFECT_DISABLE of another card with this effect is already
// applying to it, it is checked first (field::get_control), as a monster that is summoned is (e.g. two "Destiny HERO - Plasma")
#define EFFECT_MUTUAL_DISABLE_ORDER		920
#define EFFECT_CANNOT_DISABLE			3	//
#define EFFECT_SET_CONTROL				4	//
#define EFFECT_CANNOT_CHANGE_CONTROL	5	//
#define EFFECT_CANNOT_ACTIVATE			6	//
#define EFFECT_CANNOT_TRIGGER			7	//
// Rule (Q&A 6147): second flag word: an effect a card left on itself when it resolved earlier (e.g. "when you draw this card"); using it is not an activation of that card, so a "cannot be activated" restriction with EFFECT_FLAG2_ALLOW_LINGERING does not stop it
constexpr uint64_t EFFECT_FLAG2_LINGERING = 0x00004000;
// Rule (Q&A 6147): second flag word, on an EFFECT_CANNOT_TRIGGER effect: it restricts activating the card and its own effects, not EFFECT_FLAG2_LINGERING effects
constexpr uint64_t EFFECT_FLAG2_ALLOW_LINGERING = 0x00002000;
#define EFFECT_DISABLE_EFFECT			8	//
#define EFFECT_DISABLE_CHAIN			9	//
#define EFFECT_DISABLE_TRAPMONSTER		10	//
#define EFFECT_CANNOT_INACTIVATE		12	//
#define EFFECT_CANNOT_DISEFFECT			13	//
#define EFFECT_CANNOT_CHANGE_POSITION	14	//
#define EFFECT_TRAP_ACT_IN_HAND			15	//
#define EFFECT_TRAP_ACT_IN_SET_TURN		16	//
#define EFFECT_REMAIN_FIELD				17	//
#define EFFECT_MONSTER_SSET				18	//
#define EFFECT_CANNOT_SUMMON			20	//
#define EFFECT_CANNOT_FLIP_SUMMON		21	//
#define EFFECT_CANNOT_SPECIAL_SUMMON	22	//
// Official Q&A 7965: a "cannot Special Summon" effect with this flag that would apply again once the cost/material cards have left the field also blocks that Special Summon
constexpr uint64_t EFFECT_FLAG2_REAPPLY_AFTER_LEAVE = 0x00040000;
#define EFFECT_CANNOT_MSET				23	//
#define EFFECT_CANNOT_SSET				24	//
#define EFFECT_CANNOT_DRAW				25	//
#define EFFECT_CANNOT_DISABLE_SUMMON	26	//
#define EFFECT_CANNOT_DISABLE_SPSUMMON	27	//
#define EFFECT_SET_SUMMON_COUNT_LIMIT	28	//
#define EFFECT_EXTRA_SUMMON_COUNT		29	//
#define EFFECT_SPSUMMON_CONDITION		30	//
#define EFFECT_REVIVE_LIMIT				31	//
#define EFFECT_SUMMON_PROC				32	//
#define EFFECT_LIMIT_SUMMON_PROC		33	//
#define EFFECT_SPSUMMON_PROC			34	//
#define EFFECT_EXTRA_SET_COUNT			35	//
#define EFFECT_SET_PROC					36	//
#define EFFECT_LIMIT_SET_PROC			37	//
#define EFFECT_DIVINE_LIGHT				38	//
#define EFFECT_CANNOT_DISABLE_FLIP_SUMMON	39	//
#define EFFECT_INDESTRUCTABLE			40	//
#define EFFECT_INDESTRUCTABLE_EFFECT	41	//
#define EFFECT_INDESTRUCTABLE_BATTLE	42	//
#define EFFECT_UNRELEASABLE_SUM			43	//
#define EFFECT_UNRELEASABLE_NONSUM		44	//
#define EFFECT_DESTROY_SUBSTITUTE		45	//
#define EFFECT_CANNOT_RELEASE			46	//
#define EFFECT_INDESTRUCTABLE_COUNT		47	//
#define EFFECT_UNRELEASABLE_EFFECT		48	//
#define EFFECT_DESTROY_REPLACE			50	//
#define EFFECT_RELEASE_REPLACE			51	//
#define EFFECT_SEND_REPLACE				52	//
#define EFFECT_CANNOT_DISCARD_HAND		55	//
#define EFFECT_CANNOT_DISCARD_DECK		56	//
#define EFFECT_CANNOT_USE_AS_COST		57	//
#define EFFECT_CANNOT_PLACE_COUNTER		58	//
#define EFFECT_CANNOT_TO_GRAVE_AS_COST	59	//
#define EFFECT_LEAVE_FIELD_REDIRECT		60	//
#define EFFECT_TO_HAND_REDIRECT			61	//
#define EFFECT_TO_DECK_REDIRECT			62	//
#define EFFECT_TO_GRAVE_REDIRECT		63	//
#define EFFECT_REMOVE_REDIRECT			64	//
#define EFFECT_CANNOT_TO_HAND			65	//
#define EFFECT_CANNOT_TO_DECK			66	//
#define EFFECT_CANNOT_REMOVE			67	//
#define EFFECT_CANNOT_TO_GRAVE			68	//
#define EFFECT_CANNOT_TURN_SET			69	//
#define EFFECT_CANNOT_BE_BATTLE_TARGET	70	//
#define EFFECT_CANNOT_BE_EFFECT_TARGET	71	//
#define EFFECT_IGNORE_BATTLE_TARGET		72	//
#define EFFECT_CANNOT_DIRECT_ATTACK		73	//
#define EFFECT_DIRECT_ATTACK			74	//
#define EFFECT_DUAL_STATUS				75	//
#define EFFECT_EQUIP_LIMIT				76	//
#define EFFECT_DUAL_SUMMONABLE			77	//
#define EFFECT_UNION_LIMIT				78	//
#define EFFECT_REVERSE_DAMAGE			80	//
#define EFFECT_REVERSE_RECOVER			81	//
#define EFFECT_CHANGE_DAMAGE			82	//
#define EFFECT_REFLECT_DAMAGE			83	//
#define EFFECT_CANNOT_ATTACK			85	//
#define EFFECT_CANNOT_ATTACK_ANNOUNCE	86	//
#define EFFECT_CANNOT_CHANGE_POS_E		87	//
#define EFFECT_ACTIVATE_COST			90	//
#define EFFECT_SUMMON_COST				91	//
#define EFFECT_SPSUMMON_COST			92	//
#define EFFECT_FLIPSUMMON_COST			93	//
#define EFFECT_MSET_COST				94	//
#define EFFECT_SSET_COST				95	//
#define EFFECT_ATTACK_COST				96	//

#define EFFECT_UPDATE_ATTACK			100	//
#define EFFECT_SET_ATTACK				101	//
#define EFFECT_SET_ATTACK_FINAL			102	//
#define EFFECT_SET_BASE_ATTACK			103	//
// rule: a monster destroyed by battle no longer applies its own continuous effects. Upstream applies this only to EFFECT_TYPE_FIELD
// effects (effect::is_available); a single effect of the monster itself with this flag (second flag word) is also not applied
// while the monster is destroyed by battle (STATUS_BATTLE_DESTROYED), e.g. "this card's Level becomes 4 and its original ATK 1800"
constexpr uint64_t EFFECT_FLAG2_BATTLE_DESTROYED_OFF = 0x00800000;
#define EFFECT_UPDATE_DEFENSE			104	//
#define EFFECT_SET_DEFENSE				105	//
#define EFFECT_SET_DEFENSE_FINAL		106	//
#define EFFECT_SET_BASE_DEFENSE			107	//
#define EFFECT_REVERSE_UPDATE			108	//
#define EFFECT_SWAP_AD					109	//
#define EFFECT_SWAP_BASE_AD				110	//
#define EFFECT_SET_BASE_ATTACK_FINAL	111	//
#define EFFECT_SET_BASE_DEFENSE_FINAL	112	//
#define EFFECT_ADD_CODE					113	//
#define EFFECT_CHANGE_CODE				114	//
#define EFFECT_ADD_TYPE					115	//
#define EFFECT_REMOVE_TYPE				116	//
#define EFFECT_CHANGE_TYPE				117	//
#define EFFECT_ADD_RACE					120	//
#define EFFECT_REMOVE_RACE				121	//
#define EFFECT_CHANGE_RACE				122	//
#define EFFECT_ADD_ATTRIBUTE			125	//
#define EFFECT_REMOVE_ATTRIBUTE			126	//
#define EFFECT_CHANGE_ATTRIBUTE			127	//
#define EFFECT_UPDATE_LEVEL				130	//
#define EFFECT_CHANGE_LEVEL				131	//
#define EFFECT_UPDATE_RANK				132 //
#define EFFECT_CHANGE_RANK				133 //
#define EFFECT_UPDATE_LSCALE			134 //
#define EFFECT_CHANGE_LSCALE			135 //
#define EFFECT_UPDATE_RSCALE			136 //
#define EFFECT_CHANGE_RSCALE			137 //
#define EFFECT_SET_POSITION				140 //
#define EFFECT_SELF_DESTROY				141 //
#define EFFECT_SELF_TOGRAVE				142
#define EFFECT_DOUBLE_TRIBUTE			150
#define EFFECT_DECREASE_TRIBUTE			151
#define EFFECT_DECREASE_TRIBUTE_SET		152
#define EFFECT_EXTRA_RELEASE			153
#define EFFECT_TRIBUTE_LIMIT			154
#define EFFECT_EXTRA_RELEASE_SUM		155
//#define EFFECT_TRIPLE_TRIBUTE			156
#define EFFECT_ADD_EXTRA_TRIBUTE		157
#define EFFECT_EXTRA_RELEASE_NONSUM		158
#define EFFECT_PUBLIC					160
#define EFFECT_COUNTER_PERMIT			0x10000
#define EFFECT_COUNTER_LIMIT			0x20000
#define EFFECT_RCOUNTER_REPLACE			0x30000
#define EFFECT_LPCOST_CHANGE			170
#define EFFECT_LPCOST_REPLACE			171
#define EFFECT_SKIP_DP					180
#define EFFECT_SKIP_SP					181
#define EFFECT_SKIP_M1					182
#define EFFECT_SKIP_BP					183
#define EFFECT_SKIP_M2					184
#define EFFECT_CANNOT_BP				185
#define EFFECT_CANNOT_M2				186
#define EFFECT_CANNOT_EP				187
#define EFFECT_SKIP_TURN				188
#define EFFECT_SKIP_EP					189
#define EFFECT_DEFENSE_ATTACK			190
#define EFFECT_MUST_ATTACK				191
#define EFFECT_FIRST_ATTACK				192
#define EFFECT_ATTACK_ALL				193
#define EFFECT_EXTRA_ATTACK				194
//#define EFFECT_MUST_BE_ATTACKED			195
#define EFFECT_ONLY_BE_ATTACKED			196
#define EFFECT_ATTACK_DISABLED			197
#define EFFECT_NO_BATTLE_DAMAGE			200
#define EFFECT_AVOID_BATTLE_DAMAGE		201
#define EFFECT_REFLECT_BATTLE_DAMAGE	202
#define EFFECT_PIERCE					203
#define EFFECT_BATTLE_DESTROY_REDIRECT	204
#define EFFECT_BATTLE_DAMAGE_TO_EFFECT	205
#define EFFECT_BOTH_BATTLE_DAMAGE		206
#define EFFECT_ALSO_BATTLE_DAMAGE		207
#define EFFECT_CHANGE_BATTLE_DAMAGE		208
#define EFFECT_TOSS_COIN_REPLACE		220
#define EFFECT_TOSS_DICE_REPLACE		221
#define EFFECT_FUSION_MATERIAL			230
#define EFFECT_CHAIN_MATERIAL			231
#define EFFECT_EXTRA_SYNCHRO_MATERIAL	232
#define EFFECT_XYZ_MATERIAL				233
#define EFFECT_FUSION_SUBSTITUTE		234
#define EFFECT_CANNOT_BE_FUSION_MATERIAL	235
#define EFFECT_CANNOT_BE_SYNCHRO_MATERIAL	236
#define EFFECT_SYNCHRO_MATERIAL_CUSTOM		237
#define EFFECT_CANNOT_BE_XYZ_MATERIAL		238
#define EFFECT_CANNOT_BE_LINK_MATERIAL		239
#define EFFECT_SYNCHRO_LEVEL				240
#define EFFECT_RITUAL_LEVEL					241
#define EFFECT_XYZ_LEVEL					242
#define EFFECT_EXTRA_RITUAL_MATERIAL		243
#define EFFECT_NONTUNER						244
#define EFFECT_OVERLAY_REMOVE_REPLACE		245
#define EFFECT_SCRAP_CHIMERA				246
#define EFFECT_TUNE_MAGICIAN_X				247
#define EFFECT_PRE_MONSTER				250
#define EFFECT_MATERIAL_CHECK			251
#define EFFECT_DISABLE_FIELD			260
#define EFFECT_USE_EXTRA_MZONE			261
#define EFFECT_USE_EXTRA_SZONE			262
#define EFFECT_MAX_MZONE				263
#define EFFECT_MAX_SZONE				264
#define EFFECT_MUST_USE_MZONE			265
#define EFFECT_HAND_LIMIT				270
#define EFFECT_DRAW_COUNT				271
#define EFFECT_SPIRIT_DONOT_RETURN		280
#define EFFECT_SPIRIT_MAYNOT_RETURN		281
#define EFFECT_CHANGE_ENVIRONMENT		290
#define EFFECT_NECRO_VALLEY				291
#define EFFECT_FORBIDDEN				292
#define EFFECT_NECRO_VALLEY_IM			293
#define EFFECT_REVERSE_DECK				294
#define EFFECT_REMOVE_BRAINWASHING		295
#define EFFECT_BP_TWICE					296
#define EFFECT_UNIQUE_CHECK				297
#define EFFECT_MATCH_KILL				300
#define EFFECT_SYNCHRO_CHECK			310
#define EFFECT_QP_ACT_IN_NTPHAND		311
#define EFFECT_MUST_BE_SMATERIAL		312
#define EFFECT_TO_GRAVE_REDIRECT_CB		313
#define EFFECT_CHANGE_INVOLVING_BATTLE_DAMAGE	314
//#define EFFECT_CHANGE_RANK_FINAL		315
#define EFFECT_MUST_BE_FMATERIAL		316
#define EFFECT_MUST_BE_XMATERIAL		317
#define EFFECT_MUST_BE_LMATERIAL		318
#define EFFECT_SPSUMMON_PROC_G			320
// official 24346: marks the operation reserved by Duel.ReserveSummonOperation, run after the chain link; summons in it are performed at once
constexpr uint64_t EFFECT_FLAG2_SUMMON_AFTER_CHAIN = 0x00010000;
#define EFFECT_SPSUMMON_COUNT_LIMIT		330
#define EFFECT_LEFT_SPSUMMON_COUNT		331
#define EFFECT_CANNOT_SELECT_BATTLE_TARGET	332
#define EFFECT_CANNOT_SELECT_EFFECT_TARGET	333
#define EFFECT_ADD_SETCODE				334
#define EFFECT_NO_EFFECT_DAMAGE			335
//#define EFFECT_UNSUMMONABLE_CARD		336
#define EFFECT_DISCARD_COST_CHANGE		338
#define EFFECT_HAND_SYNCHRO				339
#define EFFECT_ADD_FUSION_CODE			340
#define EFFECT_ADD_FUSION_SETCODE		341
#define EFFECT_ONLY_ATTACK_MONSTER		343
#define EFFECT_MUST_ATTACK_MONSTER		344
#define EFFECT_PATRICIAN_OF_DARKNESS	345
#define EFFECT_EXTRA_ATTACK_MONSTER		346
#define EFFECT_UNION_STATUS				347
#define EFFECT_OLDUNION_STATUS			348
//#define EFFECT_ADD_FUSION_ATTRIBUTE		349
//#define EFFECT_REMOVE_FUSION_ATTRIBUTE	350
#define EFFECT_CHANGE_FUSION_ATTRIBUTE	351
#define EFFECT_EXTRA_FUSION_MATERIAL	352
#define EFFECT_TUNER_MATERIAL_LIMIT		353
#define EFFECT_ADD_LINK_CODE				354
//#define EFFECT_ADD_LINK_SETCODE			355
#define EFFECT_ADD_LINK_ATTRIBUTE		356
#define EFFECT_ADD_LINK_RACE			357
#define EFFECT_EXTRA_LINK_MATERIAL		358
#define EFFECT_QP_ACT_IN_SET_TURN		359
#define EFFECT_EXTRA_PENDULUM_SUMMON	360
#define EFFECT_MATERIAL_LIMIT			361
#define EFFECT_SET_BATTLE_ATTACK		362
#define EFFECT_SET_BATTLE_DEFENSE		363
#define EFFECT_OVERLAY_RITUAL_MATERIAL	364
#define EFFECT_CHANGE_GRAVE_ATTRIBUTE	365
#define EFFECT_CHANGE_GRAVE_RACE		366
#define EFFECT_ACTIVATION_COUNT_LIMIT	367
#define EFFECT_LIMIT_SPECIAL_SUMMON_POSITION	368
#define EFFECT_TUNER					369
#define EFFECT_KAISER_COLOSSEUM			370
#define EFFECT_REPLACE_DAMAGE			371
#define EFFECT_XYZ_MIN_COUNT			372
#define EFFECT_SYNCHRO_LEVEL_EX		373
#define EFFECT_RITUAL_LEVEL_EX		374
#define EFFECT_DOUBLE_XMATERIAL		375
#define EFFECT_REVEAL_ONFIELD			376
#define EFFECT_ADD_CARD_TYPE			377
#define EFFECT_REMOVE_CARD_TYPE		378
#define EFFECT_CHANGE_CARD_TYPE		379
#define EFFECT_OPPO_SELECT_SPSUMMON_ZONE	380
// codes added by this fixed engine are numbered from 900, away from the numbers upstream will use next
// the monster cannot attack monsters for which the value function returns true; unlike EFFECT_CANNOT_SELECT_BATTLE_TARGET
// it is checked again after the attack declaration, so a target that comes to meet the condition causes a replay
#define EFFECT_CANNOT_ATTACK_MONSTER		900

//#define EVENT_STARTUP		1000
#define EVENT_FLIP			1001
#define EVENT_FREE_CHAIN	1002
#define EVENT_DESTROY		1010
#define EVENT_REMOVE		1011
#define EVENT_TO_HAND		1012
#define EVENT_TO_DECK		1013
#define EVENT_TO_GRAVE		1014
#define EVENT_LEAVE_FIELD	1015
#define EVENT_CHANGE_POS	1016
#define EVENT_RELEASE		1017
#define EVENT_DISCARD		1018
#define EVENT_LEAVE_FIELD_P	1019
#define EVENT_CHAIN_SOLVING		1020
#define EVENT_CHAIN_ACTIVATING	1021
#define EVENT_CHAIN_SOLVED		1022
//#define EVENT_CHAIN_ACTIVATED	1023
#define EVENT_CHAIN_NEGATED		1024
#define EVENT_CHAIN_DISABLED	1025
#define EVENT_CHAIN_END			1026
#define EVENT_CHAINING			1027
#define EVENT_BECOME_TARGET		1028
#define EVENT_DESTROYED			1029
#define EVENT_MOVE				1030
#define EVENT_LEAVE_GRAVE		1031
#define EVENT_LEAVE_DECK		1032
#define EVENT_ADJUST			1040
#define EVENT_BREAK_EFFECT		1050
#define EVENT_SUMMON_SUCCESS		1100
#define EVENT_FLIP_SUMMON_SUCCESS	1101
#define EVENT_SPSUMMON_SUCCESS		1102
#define EVENT_SUMMON				1103
#define EVENT_FLIP_SUMMON			1104
#define EVENT_SPSUMMON				1105
#define EVENT_MSET					1106
#define EVENT_SSET					1107
#define EVENT_BE_MATERIAL			1108
#define EVENT_BE_PRE_MATERIAL		1109
#define EVENT_DRAW					1110
#define EVENT_DAMAGE				1111
#define EVENT_RECOVER				1112
#define EVENT_PREDRAW				1113
#define EVENT_SUMMON_NEGATED		1114
#define EVENT_FLIP_SUMMON_NEGATED	1115
#define EVENT_SPSUMMON_NEGATED		1116
#define EVENT_SPSUMMON_SUCCESS_G_P	1117
#define EVENT_CONTROL_CHANGED		1120
#define EVENT_EQUIP					1121
#define EVENT_ATTACK_ANNOUNCE		1130
// rule: an attack made by an effect without an attack declaration (Duel.CalculateDamage with a new attack) is still an attack.
// This event is raised just before such an attack starts (field::process_damage_step), so a lingering "negate an attack" effect
// can negate it; a negated one does not enter the Damage Step. (A number of the codes added by this fixed engine, used as an event.)
#define EVENT_ATTACK_WITHOUT_DECLARE	921
#define EVENT_BE_BATTLE_TARGET		1131
#define EVENT_BATTLE_START			1132
#define EVENT_BATTLE_CONFIRM		1133
#define EVENT_PRE_DAMAGE_CALCULATE	1134
//#define EVENT_DAMAGE_CALCULATING	1135
#define EVENT_PRE_BATTLE_DAMAGE		1136
//#define EVENT_BATTLE_END			1137
#define EVENT_BATTLED				1138
#define EVENT_BATTLE_DESTROYING		1139
#define EVENT_BATTLE_DESTROYED		1140
#define EVENT_DAMAGE_STEP_END		1141
#define EVENT_ATTACK_DISABLED		1142
#define EVENT_BATTLE_DAMAGE			1143
#define EVENT_TOSS_DICE				1150
#define EVENT_TOSS_COIN				1151
#define EVENT_TOSS_COIN_NEGATE		1152
#define EVENT_TOSS_DICE_NEGATE		1153
#define EVENT_LEVEL_UP				1200
#define EVENT_PAY_LPCOST			1201
#define EVENT_DETACH_MATERIAL		1202
#define EVENT_TURN_END				1210
#define EVENT_PHASE					0x1000
#define EVENT_PHASE_START			0x2000
#define EVENT_ADD_COUNTER			0x10000
#define EVENT_REMOVE_COUNTER		0x20000
#define EVENT_CUSTOM				0x10000000

constexpr int32_t DOUBLE_DAMAGE = INT32_MIN;
constexpr int32_t HALF_DAMAGE = INT32_MIN + 1;
// added by this fixed engine (second flag word): an EFFECT_SELF_DESTROY effect that is also checked at the moment a temporarily
// banished card comes back to the Monster Zone although it can no longer be a monster, before the rules send it to the GY
constexpr uint64_t EFFECT_FLAG2_SELFDES_ON_RETURN = 0x00080000;

constexpr uint32_t MAX_PARAMETER = 0xffffU;
constexpr uint32_t MAX_XYZ_LEVEL = 0x0fffU;

// added by this fixed engine (codes from 900): a card that came face-up onto the field in the same processing as the events
// that follow (its effects are not enabled yet, e.g. flipped face-up by the resolving effect): its trigger effects still get those
// events, while its other effects do not apply to them yet. Given by the effect that does both at the same time, for that moment
#define EFFECT_TRIGGER_BEFORE_ENABLED	940

// flag effect
#define EFFECT_FLAG_EFFECT	0x20000000U
#define MAX_CARD_ID			0x0fffffffU

// The type of effect code
enum code_type : int32_t {
	CODE_CUSTOM = 1,	// header + id (28 bits)
	CODE_COUNTER,		// header + counter_id (16 bits)
	CODE_PHASE,			// header + phase_id (12 bits)
	CODE_VALUE,			// numeric value, max = 4095
};

const std::unordered_set<uint32_t> continuous_event{
	EVENT_ADJUST,
	EVENT_BREAK_EFFECT,
	EVENT_TURN_END,
	EVENT_PRE_BATTLE_DAMAGE,
	EVENT_SPSUMMON_SUCCESS_G_P,
};

const std::unordered_set<uint32_t> affect_summoning_effect{
	EFFECT_CANNOT_DISABLE_SUMMON,
	EFFECT_CANNOT_DISABLE_SPSUMMON,
	EVENT_BE_PRE_MATERIAL,
};

#endif /* EFFECT_H_ */
