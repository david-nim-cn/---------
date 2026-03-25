package com.luwei.prospect.common.web.exception;

import lombok.Getter;

/**
 * 业务异常
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Getter
public class BusinessException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    /**
     * 错误码
     */
    private final Integer code;

    /**
     * 错误消息
     */
    private final String message;

    public BusinessException(Integer code, String message) {
        super(message);
        this.code = code;
        this.message = message;
    }

    public BusinessException(ErrorCode errorCode) {
        this(errorCode.getCode(), errorCode.getMessage());
    }

    /**
     * 业务异常枚举
     */
    public enum ErrorCode {
        // 通用错误码 (1000-1999)
        SUCCESS(200, "成功"),
        BAD_REQUEST(400, "请求参数错误"),
        UNAUTHORIZED(401, "未授权"),
        FORBIDDEN(403, "无权限访问"),
        NOT_FOUND(404, "资源不存在"),
        INTERNAL_SERVER_ERROR(500, "服务器内部错误"),

        // 用户错误码 (2000-2999)
        USER_NOT_FOUND(2001, "用户不存在"),
        USER_PASSWORD_ERROR(2002, "密码错误"),
        USER_DISABLED(2003, "用户已被禁用"),
        USER_ALREADY_EXISTS(2004, "用户已存在"),

        // 项目错误码 (3000-3999)
        PROJECT_NOT_FOUND(3001, "项目不存在"),
        PROJECT_STATUS_ERROR(3002, "项目状态错误"),
        PROJECT_ALREADY_EXISTS(3003, "项目编号已存在"),

        // 钻孔错误码 (4000-4999)
        HOLE_NOT_FOUND(4001, "钻孔不存在"),
        HOLE_STATUS_ERROR(4002, "钻孔状态错误"),
        HOLE_ALREADY_EXISTS(4003, "钻孔编号已存在");

        private final Integer code;
        private final String message;

        ErrorCode(Integer code, String message) {
            this.code = code;
            this.message = message;
        }
    }
}
