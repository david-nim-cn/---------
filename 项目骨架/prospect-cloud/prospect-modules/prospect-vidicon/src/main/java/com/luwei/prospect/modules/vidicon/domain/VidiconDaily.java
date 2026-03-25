package com.luwei.prospect.modules.vidicon.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 监控设备日报实体
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@TableName("vidicon_daily")
public class VidiconDaily implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 项目ID
     */
    private Long projectId;

    /**
     * 监控设备ID（为NULL表示项目整体统计）
     */
    private Long vidiconId;

    /**
     * 在线数量
     */
    private Integer onlineNum;

    /**
     * 离线数量
     */
    private Integer offlineNum;

    /**
     * 总数
     */
    private Integer total;

    /**
     * 在线率（百分比）
     */
    private BigDecimal onlineRate;

    /**
     * 统计日期
     */
    private LocalDate recordDate;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
