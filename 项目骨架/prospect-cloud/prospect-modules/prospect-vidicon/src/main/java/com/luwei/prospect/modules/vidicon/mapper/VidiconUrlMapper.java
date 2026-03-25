package com.luwei.prospect.modules.vidicon.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.luwei.prospect.modules.vidicon.domain.VidiconUrl;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 监控视频/照片URL记录Mapper
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Mapper
public interface VidiconUrlMapper extends BaseMapper<VidiconUrl> {

    /**
     * 查询钻孔的照片记录
     *
     * @param holeId 钻孔ID
     * @param startTime 开始时间
     * @param endTime 结束时间
     * @return 照片记录列表
     */
    List<VidiconUrl> selectPhotosByHoleId(@Param("holeId") Long holeId,
                                         @Param("startTime") LocalDateTime startTime,
                                         @Param("endTime") LocalDateTime endTime);

    /**
     * 查询钻孔的视频记录
     *
     * @param holeId 钻孔ID
     * @param startTime 开始时间
     * @param endTime 结束时间
     * @return 视频记录列表
     */
    List<VidiconUrl> selectVideosByHoleId(@Param("holeId") Long holeId,
                                         @Param("startTime") LocalDateTime startTime,
                                         @Param("endTime") LocalDateTime endTime);

    /**
     * 查询监控设备最新的照片
     *
     * @param vidiconId 监控设备ID
     * @param count 数量
     * @return 照片记录列表
     */
    List<VidiconUrl> selectLatestPhotos(@Param("vidiconId") Long vidiconId,
                                       @Param("count") Integer count);

    /**
     * 查询监控设备最新的视频
     *
     * @param vidiconId 监控设备ID
     * @param startTime 开始时间
     * @param endTime 结束时间
     * @return 视频记录列表
     */
    List<VidiconUrl> selectLatestVideos(@Param("vidiconId") Long vidiconId,
                                        @Param("startTime") LocalDateTime startTime,
                                        @Param("endTime") LocalDateTime endTime);

    /**
     * 批量插入URL记录
     *
     * @param urls URL记录列表
     * @return 影响行数
     */
    Integer batchInsert(@Param("urls") List<VidiconUrl> urls);

    /**
     * 删除过期的记录
     *
     * @param beforeTime 时间（此时间之前的记录）
     * @return 影响行数
     */
    Integer deleteExpiredRecords(@Param("beforeTime") LocalDateTime beforeTime);
}
