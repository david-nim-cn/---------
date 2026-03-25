package com.luwei.prospect.modules.vidicon.domain;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 监控设备实体
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@TableName("vidicon")
public class Vidicon implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "id", type = IdType.AUTO)
    private Long id;

    /**
     * 设备编号
     */
    private String code;

    /**
     * 序列号
     */
    private String serialNumber;

    /**
     * 企业ID
     */
    private Long companyId;

    /**
     * 借出项目ID
     */
    private Long projectId;

    /**
     * 借出状态：0-空闲，1-借出
     */
    private Integer usageStatus;

    /**
     * 使用记录ID
     */
    private Long usageId;

    /**
     * 位置
     */
    private String site;

    /**
     * 删除状态：0-未删除，1-已删除
     */
    private Integer ifDeleted;

    /**
     * 设备类型：0-照片型，1-视频型
     */
    private Integer type;

    /**
     * 直播密钥
     */
    private String secretKey;

    /**
     * 制造商
     */
    private String manufacturer;

    /**
     * 型号
     */
    private String model;

    /**
     * 购买日期
     */
    private LocalDate purchaseDate;

    /**
     * 保修期至
     */
    private LocalDate warrantyDate;

    /**
     * 设备状态：1-正常，0-故障
     */
    private Integer status;

    /**
     * 在线状态：0-离线，1-在线（从视频云平台获取，不存储）
     */
    @TableField(exist = false)
    private Integer onlineStatus;

    /**
     * 最后在线时间
     */
    @TableField(exist = false)
    private LocalDateTime lastOnlineTime;

    /**
     * 视频流URL（从视频云平台获取）
     */
    @TableField(exist = false)
    private String liveStreamUrl;

    /**
     * 萤石云设备序列号
     */
    @TableField(exist = false)
    private String ys7SerialNumber;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;

    @Version
    private Integer version;

    /**
     * 判断设备是否在线
     */
    public boolean isOnline() {
        return onlineStatus != null && onlineStatus == 1;
    }

    /**
     * 判断设备是否借出
     */
    public boolean isBorrowed() {
        return usageStatus != null && usageStatus == 1;
    }

    /**
     * 判断设备是否正常
     */
    public boolean isNormal() {
        return status != null && status == 1;
    }

    /**
     * 判断是否为照片型设备
     */
    public boolean isPhotoType() {
        return type != null && type == 0;
    }

    /**
     * 判断是否为视频型设备
     */
    public boolean isVideoType() {
        return type != null && type == 1;
    }
}
