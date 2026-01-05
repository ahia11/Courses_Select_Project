package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.Student;

/**
 * 学生档案Service接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface IStudentService {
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
     * 批量删除学生档案
     * 
     * @param studentIds 需要删除的学生档案主键集合
     * @return 结果
     */
    public int deleteStudentByStudentIds(Long[] studentIds);

    /**
     * 删除学生档案信息
     * 
     * @param studentId 学生档案主键
     * @return 结果
     */
    public int deleteStudentByStudentId(Long studentId);

    /**
     * 根据系统用户ID查询学生信息
     * 
     * @param sysUserId 系统用户ID
     * @return 学生信息
     */
    public Student selectStudentBySysUserId(Long sysUserId);
}
