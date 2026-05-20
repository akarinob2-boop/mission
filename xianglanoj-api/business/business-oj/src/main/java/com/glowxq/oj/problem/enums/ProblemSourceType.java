package com.glowxq.oj.problem.enums;

import com.glowxq.core.common.enums.base.BaseType;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.apache.commons.lang3.StringUtils;

import java.util.List;
import java.util.Objects;

/**
 * @author glowxq
 * @version 1.0
 * @date 2025/1/20
 */
@AllArgsConstructor
@Getter
public enum ProblemSourceType implements BaseType {
    XiangLanOJ("XiangLanOJ", "XiangLanOJ"),
    GlowOJ("GlowOJ", "XiangLanOJ"),
    Hoj("Hoj", "Hoj"),
    Hydro("Hydro", "Hydro"),
    Other("Other", "Other");

    /**
     * code
     */
    private final String code;

    /**
     * 最近类型
     */
    private final String name;

    /**
     * 根据code获取枚举
     *
     * @param code
     * @return
     */
    public static ProblemSourceType matchCode(String code) {
        if (StringUtils.isBlank(code)) {
            return null;
        }
        String normalizedCode = normalizeCode(code);
        for (ProblemSourceType problemSourceType : ProblemSourceType.values()) {
            if (problemSourceType.getCode().equals(normalizedCode)) {
                return problemSourceType;
            }
        }
        return null;
    }

    public static boolean isXiangLanOjCode(String code) {
        return Objects.equals(XiangLanOJ.getCode(), code) || Objects.equals(GlowOJ.getCode(), code);
    }

    public static String normalizeCode(String code) {
        if (isXiangLanOjCode(code)) {
            return XiangLanOJ.getCode();
        }
        return code;
    }

    public static List<String> compatibleCodes(String code) {
        if (StringUtils.isBlank(code)) {
            return List.of();
        }
        if (isXiangLanOjCode(code)) {
            return List.of(XiangLanOJ.getCode(), GlowOJ.getCode());
        }
        return List.of(code);
    }
}
