package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.Student;

/**
 * 学生档案Mapper接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface StudentMapper 
{
    /**
     * 查询学生档案
     * 
     * @param studentId 学生档案主键
     * @return 学生档案
     */
    public Student selectStudentByStudentId(Long studentId);

    /**
     * 查询学生档案列表
     * 
     * @param student 学生档案
     * @return 学生档案集合
     */
    public List<Student> selectStudentList(Student student);

    /**
     * 新增学生档案
     * 
     * @param student 学生档案
     * @return 结果
     */
    public int insertStudent(Student student);

    /**
     * 修改学生档案
     * 
     * @param student 学生档案
     * @return 结果
     */
    public int updateStudent(Student student);

    /**
     * 删除学生档案
     * 
     * @param studentId 学生档案主键
     * @return 结果
     */
    public int deleteStudentByStudentId(Long studentId);

    /**
     * 批量删除学生档案
     * 
     * @param studentIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteStudentByStudentIds(Long[] studentIds);

    /**
     * 根据系统用户ID查询学生信息
     * * @param sysUserId 系统用户ID
     * @return 学生信息
     */
    public Student selectStudentBySysUserId(Long sysUserId);
}
