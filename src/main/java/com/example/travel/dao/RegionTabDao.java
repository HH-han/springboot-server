package com.example.travel.dao;

import com.example.travel.entity.RegionTab;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface RegionTabDao {
    
    /**
     * 根据ID查询地区标签
     */
    RegionTab findById(@Param("id") Integer id);
    
    /**
     * 查询所有地区标签
     */
    List<RegionTab> findAll();
    
    /**
     * 根据名称查询地区标签
     */
    RegionTab findByName(@Param("name") String name);
    
    /**
     * 新增地区标签
     */
    int insert(RegionTab regionTab);
    
    /**
     * 更新地区标签
     */
    int update(RegionTab regionTab);
    
    /**
     * 删除地区标签
     */
    int delete(@Param("id") Integer id);
    
    /**
     * 统计地区标签总数
     */
    int count();
}
