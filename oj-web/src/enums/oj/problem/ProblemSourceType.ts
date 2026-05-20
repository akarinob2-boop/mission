import type { BaseEnum } from '@/enums/base';

// 题目来源类型枚举接口
interface ProblemSourceTypeEnum extends BaseEnum {
  tooltip?: string;
  text?: string;
  hidden?: boolean;
  aliasFor?: string;
}

export const XIANG_LAN_OJ_SOURCE_CODE = 'XiangLanOJ';
export const LEGACY_GLOW_OJ_SOURCE_CODE = 'GlowOJ';

export function normalizeProblemSourceCode(code?: string | null): string {
  if (code === XIANG_LAN_OJ_SOURCE_CODE || code === LEGACY_GLOW_OJ_SOURCE_CODE) {
    return XIANG_LAN_OJ_SOURCE_CODE;
  }
  return code || '';
}

/**
 * 题目来源类型枚举
 * 用于标识不同的题目来源
 */
export const ProblemSourceType: { [key: string]: ProblemSourceTypeEnum } = {
  /**
   * XiangLanOJ
   */
  XiangLanOJ: {
    code: XIANG_LAN_OJ_SOURCE_CODE,
    name: 'XiangLanOJ',
    tooltip: 'XiangLanOJ自建题目',
    text: 'XiangLanOJ自建题目'
  },

  /**
   * GlowOJ 兼容旧值
   */
  GlowOJ: {
    code: LEGACY_GLOW_OJ_SOURCE_CODE,
    name: 'XiangLanOJ',
    tooltip: 'XiangLanOJ自建题目（兼容旧版 GlowOJ 数据）',
    text: 'XiangLanOJ自建题目',
    hidden: true,
    aliasFor: XIANG_LAN_OJ_SOURCE_CODE
  },

  /**
   * Hoj
   */
  HOJ: {
    code: 'Hoj',
    name: 'Hoj',
    tooltip: 'Hoj',
    text: 'Hoj来源的题目'
  },

  /**
   * Hydro
   */
  HYDRO: {
    code: 'Hydro',
    name: 'Hydro',
    tooltip: 'Hydro',
    text: 'Hydro来源的题目'
  },

  /**
   * Other
   */
  OTHER: {
    code: 'Other',
    name: 'Other',
    tooltip: 'Other',
    text: '其他来源的题目'
  }
};

/**
 * 根据code获取枚举
 * @param code
 * @returns 枚举值或null
 */
export function matchCode(code: string): ProblemSourceTypeEnum | null {
  const enumValues = Object.values(ProblemSourceType);
  const normalizedCode = normalizeProblemSourceCode(code);
  const matched = enumValues.find(item => item.code === normalizedCode) || null;
  if (matched?.aliasFor) {
    return enumValues.find(item => item.code === matched.aliasFor && !item.hidden) || matched;
  }
  return matched && !matched.hidden ? matched : matched;
}
