package com.example.travel.dao;

import com.example.travel.entity.TravelDestination;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TravelDestinationDao {
    
    /**
     * 根据ID查询旅游目的地
     */
    TravelDestination findById(@Param("id") Integer id);
    
    /**
     * 查询所有旅游目的地
     */
    List<TravelDestination> findAll();
    
    /**
     * 根据地区ID查询旅游目的地
     */
    List<TravelDestination> findByRegionId(@Param("regionId") Integer regionId);
    
    /**
     * 根据地区名称查询旅游目的地
     */
    List<TravelDestination> findByRegionName(@Param("regionName") String regionName);
    
    /**
     * 新增旅游目的地
     */
    int insert(TravelDestination travelDestination);
    
    /**
     * 更新旅游目的地
     */
    int update(TravelDestination travelDestination);
    
    /**
     * 删除旅游目的地
     */
    int delete(@Param("id") Integer id);
    
    /**
     * 统计旅游目的地总数
     */
    int count();
    
    /**
     * 根据地区名称统计旅游目的地数量
     */
    int countByRegionName(@Param("regionName") String regionName);
    
    /**
     * 查询所有旅游目的地及其城市列表
     */
    List<TravelDestination> getTravelDestinationsWithCities();
}
