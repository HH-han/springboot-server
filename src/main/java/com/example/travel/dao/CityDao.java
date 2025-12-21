package com.example.travel.dao;

import com.example.travel.entity.City;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface CityDao {
    
    /**
     * 根据ID查询城市
     */
    City findById(@Param("id") Integer id);
    
    /**
     * 查询所有城市
     */
    List<City> findAll();
    
    /**
     * 根据目的地ID查询城市
     */
    List<City> findByDestinationId(@Param("destinationId") Integer destinationId);
    
    /**
     * 根据地区名称查询城市
     */
    List<City> findByRegionName(@Param("regionName") String regionName);
    
    /**
     * 新增城市
     */
    int insert(City city);
    
    /**
     * 更新城市
     */
    int update(City city);
    
    /**
     * 删除城市
     */
    int delete(@Param("id") Integer id);
    
    /**
     * 统计城市总数
     */
    int count();
    
    /**
     * 根据目的地ID统计城市数量
     */
    int countByDestinationId(@Param("destinationId") Integer destinationId);
    
    /**
     * 批量插入城市
     */
    int batchInsert(@Param("cities") List<City> cities);
}
