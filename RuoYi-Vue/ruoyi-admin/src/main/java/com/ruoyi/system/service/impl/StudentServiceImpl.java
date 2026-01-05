package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.StudentMapper;
import com.ruoyi.system.domain.Student;
import com.ruoyi.system.service.IStudentService;

/**
 * 学生档案Service业务层处理
 * 
 * @author dearX
 * @date 2025-12-24
 */
@Service
public class StudentServiceImpl implements IStudentService {
    @Autowired
    private StudentMapper studentMapper;

    /**
     * 查询学生档案
     * 
     * @param studentId 学生档案主键
     * @return 学生档案
     */
    @Override
    public Student selectStudentByStudentId(Long studentId) {
        return studentMapper.selectStudentByStudentId(studentId);
    }

    /**
     * 查询学生档案列表
     * 
     * @param student 学生档案
     * @return 学生档案
     */
    @Override
    public List<Student> selectStudentList(Student student) {
        return studentMapper.selectStudentList(student);
    }

    /**
     * 新增学生档案
     * 
     * @param student 学生档案
     * @return 结果
     */
    @Override
    public int insertStudent(Student student) {
        student.setCreateTime(DateUtils.getNowDate());
        return studentMapper.insertStudent(student);
    }

    /**
     * 修改学生档案
     * 
     * @param student 学生档案
     * @return 结果
     */
    @Override
    public int updateStudent(Student student) {
        student.setUpdateTime(DateUtils.getNowDate());
        return studentMapper.updateStudent(student);
    }

    /**
     * 批量删除学生档案
     * 
     * @param studentIds 需要删除的学生档案主键
     * @return 结果
     */
    @Override
    public int deleteStudentByStudentIds(Long[] studentIds) {
        return studentMapper.deleteStudentByStudentIds(studentIds);
    }

    /**
     * 删除学生档案信息
     * 
     * @param studentId 学生档案主键
     * @return 结果
     */
    @Override
    public int deleteStudentByStudentId(Long studentId) {
        return studentMapper.deleteStudentByStudentId(studentId);
    }

    /**
     * 根据系统用户ID查询学生信息
     * 
     * @param sysUserId 系统用户ID
     * @return 学生信息
     */
    @Override
    public Student selectStudentBySysUserId(Long sysUserId) {
        return studentMapper.selectStudentBySysUserId(sysUserId);
    }
}
