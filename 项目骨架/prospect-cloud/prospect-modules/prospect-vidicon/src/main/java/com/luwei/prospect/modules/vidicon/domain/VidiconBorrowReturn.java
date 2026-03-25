package com.luwei.prospect.modules.vidicon.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 监控设备借用归还记录实体
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@TableName("vidicon_borrow_return")
public class VidiconBorrowReturn implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 监控设备ID
     */
    private Long vidiconId;

    /**
     * 借出项目ID
     */
    private Long projectId;

    /**
     * 借用人ID
     */
    private Long borrowUserId;

    /**
     * 归还人ID
     */
    private Long returnUserId;

    /**
     * 借用时间
     */
    private LocalDateTime borrowTime;

    /**
     * 归还时间
     */
    private LocalDateTime returnTime;

    /**
     * 借用原因
     */
    private String borrowReason;

    /**
     * 归还备注
     */
    private String returnRemarks;

    /**
     * 工作流实例ID
     */
    private String processInstanceId;

    /**
     * 状态：BORROWED-已借出，RETURNED-已归还
     */
    private String status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    @Version
    private Integer version;

    /**
     * 判断是否已借出
     */
    public boolean isBorrowed() {
        return "BORROWED".equals(status);
    }

    /**
     * 判断是否已归还
     */
    public boolean isReturned() {
        return "RETURNED".equals(status);
    }
}
