package com.luwei.prospect.modules.vidicon.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 监控设备DTO
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "监控设备信息")
public class VidiconDTO {

    @Schema(description = "设备ID")
    private Long id;

    @Schema(description = "设备编号")
    private String code;

    @Schema(description = "序列号")
    private String serialNumber;

    @Schema(description = "企业ID")
    private Long companyId;

    @Schema(description = "借出项目ID")
    private Long projectId;

    @Schema(description = "借出项目名称")
    private String projectName;

    @Schema(description = "借出状态：0-空闲，1-借出")
    private Integer usageStatus;

    @Schema(description = "使用记录ID")
    private Long usageId;

    @Schema(description = "位置")
    private String site;

    @Schema(description = "设备类型：0-照片型，1-视频型")
    private Integer type;

    @Schema(description = "制造商")
    private String manufacturer;

    @Schema(description = "型号")
    private String model;

    @Schema(description = "购买日期")
    private LocalDate purchaseDate;

    @Schema(description = "保修期至")
    private LocalDate warrantyDate;

    @Schema(description = "设备状态：1-正常，0-故障")
    private Integer status;

    @Schema(description = "在线状态：0-离线，1-在线")
    private Integer onlineStatus;

    @Schema(description = "最后在线时间")
    private LocalDateTime lastOnlineTime;

    @Schema(description = "绑定钻孔数量")
    private Integer boundHoleCount;

    @Schema(description = "创建时间")
    private LocalDateTime createTime;

    @Schema(description = "更新时间")
    private LocalDateTime updateTime;
}
