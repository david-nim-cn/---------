package com.luwei.prospect.modules.vidicon.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.luwei.prospect.modules.vidicon.domain.HoleVidicon;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 钻孔监控绑定Mapper
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Mapper
public interface HoleVidiconMapper extends BaseMapper<HoleVidicon> {

    /**
     * 查询钻孔的绑定记录
     *
     * @param holeId 钻孔ID
     * @return 绑定记录列表
     */
    List<HoleVidicon> selectByHoleId(@Param("holeId") Long holeId);

    /**
     * 查询监控设备的绑定记录
     *
     * @param vidiconId 监控设备ID
     * @return 绑定记录列表
     */
    List<HoleVidicon> selectByVidiconId(@Param("vidiconId") Long vidiconId);

    /**
     * 查询钻孔当前绑定的监控设备
     *
     * @param holeId 钻孔ID
     * @return 绑定记录
     */
    HoleVidicon selectCurrentBinding(@Param("holeId") Long holeId);

    /**
     * 批量绑定监控设备到钻孔
     *
     * @param bindings 绑定记录列表
     * @return 影响行数
     */
    Integer batchInsert(@Param("bindings") List<HoleVidicon> bindings);

    /**
     * 解绑钻孔的监控设备
     *
     * @param holeId 钻孔ID
     * @param vidiconId 监控设备ID
     * @param userId 解绑人ID
     * @return 影响行数
     */
    Integer unbindHoleVidicon(@Param("holeId") Long holeId,
                             @Param("vidiconId") Long vidiconId,
                             @Param("userId") Long userId);
}
