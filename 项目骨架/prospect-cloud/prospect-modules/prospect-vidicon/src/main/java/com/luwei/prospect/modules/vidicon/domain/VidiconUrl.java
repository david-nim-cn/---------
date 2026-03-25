package com.luwei.prospect.modules.vidicon.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 监控视频/照片URL记录实体
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@TableName("vidicon_url")
public class VidiconUrl implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 钻孔ID
     */
    private Long holeId;

    /**
     * 绑定记录ID
     */
    private Long bindingId;

    /**
     * 监控设备ID
     */
    private Long vidiconId;

    /**
     * 录制/拍摄开始时间
     */
    private LocalDateTime startTime;

    /**
     * 录制/拍摄结束时间
     */
    private LocalDateTime endTime;

    /**
     * 视频/照片URL
     */
    private String url;

    /**
     * 缩略图URL
     */
    private String thumbnailUrl;

    /**
     * 类型：0-照片，1-视频
     */
    private Integer type;

    /**
     * 文件大小（字节）
     */
    private Long fileSize;

    /**
     * 视频时长（秒）
     */
    private Integer duration;

    /**
     * 存储类型：OSS-阿里云OSS，LOCAL-本地存储，YS7-萤石云
     */
    private String storageType;

    /**
     * 云端文件ID（用于删除云端的文件）
     */
    private String cloudFileId;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    /**
     * 判断是否为照片
     */
    public boolean isPhoto() {
        return type != null && type == 0;
    }

    /**
     * 判断是否为视频
     */
    public boolean isVideo() {
        return type != null && type == 1;
    }
}
