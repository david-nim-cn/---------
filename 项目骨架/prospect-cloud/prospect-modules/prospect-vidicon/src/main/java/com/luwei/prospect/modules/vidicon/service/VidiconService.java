package com.luwei.prospect.modules.vidicon.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.luwei.prospect.modules.vidicon.domain.Vidicon;
import com.luwei.prospect.modules.vidicon.dto.*;

import java.util.List;

/**
 * 监控设备服务接口
 *
 * @author Prospect Team
 * @since 1.0.0
 */
public interface VidiconService extends IService<Vidicon> {

    /**
     * 分页查询监控设备
     *
     * @param query 查询条件
     * @return 分页结果
     */
    VidiconPageResult pageVidicons(VidiconPageQuery query);

    /**
     * 创建监控设备
     *
     * @param request 创建请求
     * @return 设备ID
     */
    Long createVidicon(VidiconCreateRequest request);

    /**
     * 更新监控设备
     *
     * @param request 更新请求
     * @return 是否成功
     */
    Boolean updateVidicon(VidiconUpdateRequest request);

    /**
     * 删除监控设备（软删除）
     *
     * @param id 设备ID
     * @return 是否成功
     */
    Boolean deleteVidicon(Long id);

    /**
     * 查询项目的监控设备列表
     *
     * @param projectId 项目ID
     * @return 监控设备列表
     */
    List<VidiconDTO> listByProjectId(Long projectId);

    /**
     * 查询空闲的监控设备列表
     *
     * @param companyId 企业ID
     * @return 空闲设备列表
     */
    List<VidiconDTO> listAvailableVidicons(Long companyId);

    /**
     * 检查设备在线状态
     *
     * @param vidiconId 设备ID
     * @return 在线状态
     */
    VidiconOnlineStatus checkOnlineStatus(Long vidiconId);

    /**
     * 批量检查设备在线状态
     *
     * @param vidiconIds 设备ID列表
     * @return 在线状态列表
     */
    List<VidiconOnlineStatus> batchCheckOnlineStatus(List<Long> vidiconIds);

    /**
     * 获取设备的最后一张照片
     *
     * @param vidiconId 设备ID
     * @param count 照片数量
     * @return 照片URL列表
     */
    List<String> getLastPhotos(Long vidiconId, Integer count);

    /**
     * 获取钻孔的最后一张照片
     *
     * @param holeId 钻孔ID
     * @param count 照片数量
     * @return 照片URL列表
     */
    List<String> getHoleLastPhotos(Long holeId, Integer count);

    /**
     * 借用监控设备
     *
     * @param request 借用请求
     * @return 借用记录ID
     */
    Long borrowVidicon(VidiconBorrowRequest request);

    /**
     * 归还监控设备
     *
     * @param request 归还请求
     * @return 是否成功
     */
    Boolean returnVidicon(VidiconReturnRequest request);
}
