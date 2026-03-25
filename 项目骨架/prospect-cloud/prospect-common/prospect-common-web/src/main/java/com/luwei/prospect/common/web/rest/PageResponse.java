package com.luwei.prospect.common.web.rest;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.List;

/**
 * 分页响应格式
 *
 * @param <T> 记录类型
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PageResponse<T> implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 数据列表
     */
    private List<T> records;

    /**
     * 总记录数
     */
    private Long total;

    /**
     * 当前页
     */
    private Long current;

    /**
     * 每页大小
     */
    private Long size;

    /**
     * 总页数
     */
    private Long pages;

    /**
     * 从Spring Data Page构建
     */
    public static <T> PageResponse<T> of(org.springframework.data.domain.Page<T> page) {
        return PageResponse.<T>builder()
            .records(page.getContent())
            .total(page.getTotalElements())
            .current((long) page.getNumber())
            .size((long) page.getSize())
            .pages((long) page.getTotalPages())
            .build();
    }

    /**
     * 空分页
     */
    public static <T> PageResponse<T> empty() {
        return PageResponse.<T>builder()
            .records(List.of())
            .total(0L)
            .current(0L)
            .size(0L)
            .pages(0L)
            .build();
    }
}
