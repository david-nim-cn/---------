package com.luwei.prospect.modules.vidicon.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.luwei.prospect.modules.vidicon.domain.Vidicon;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 监控设备Mapper
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@Mapper
public interface VidiconMapper extends BaseMapper<Vidicon> {

    /**
     * 查询企业的所有监控设备
     *
     * @param companyId 企业ID
     * @return 监控设备列表
     */
    List<Vidicon> selectByCompanyId(@Param("companyId") Long companyId);

    /**
     * 查询项目的监控设备
     *
     * @param projectId 项目ID
     * @return 监控设备列表
     */
    List<Vidicon> selectByProjectId(@Param("projectId") Long projectId);

    /**
     * 查询空闲的监控设备
     *
     * @param companyId 企业ID
     * @return 空闲设备列表
     */
    List<Vidicon> selectAvailableVidicons(@Param("companyId") Long companyId);

    /**
     * 统计企业的监控设备数量
     *
     * @param companyId 企业ID
     * @return 设备数量
     */
    Integer countByCompanyId(@Param("companyId") Long companyId);
}
