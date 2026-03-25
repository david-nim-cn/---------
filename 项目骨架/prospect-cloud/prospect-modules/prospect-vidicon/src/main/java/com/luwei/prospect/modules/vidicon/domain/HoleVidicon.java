package com.luwei.prospect.modules.vidicon.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 钻孔监控绑定实体
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@TableName("hole_vidicon")
public class HoleVidicon implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 钻孔ID
     */
    private Long holeId;

    /**
     * 监控设备ID
     */
    private Long vidiconId;

    /**
     * 绑定时间
     */
    private LocalDateTime bindTime;

    /**
     * 解绑时间
     */
    private LocalDateTime unbindTime;

    /**
     * 绑定人ID
     */
    private Long bindUserId;

    /**
     * 解绑人ID
     */
    private Long unbindUserId;

    /**
     * 绑定状态：1-已绑定，0-已解绑
     */
    private Integer status;

    /**
     * 备注
     */
    private String remarks;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    @Version
    private Integer version;

    /**
     * 判断是否已绑定
     */
    public boolean isBinded() {
        return status != null && status == 1;
    }
}
