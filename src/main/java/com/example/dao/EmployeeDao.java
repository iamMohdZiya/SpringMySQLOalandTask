package com.example.dao;

import com.example.model.Employee;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

public class EmployeeDao {
    private HibernateTemplate hibernateTemplate;

    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
        this.hibernateTemplate = hibernateTemplate;
    }

    @Transactional
    public void saveEmployee(Employee e) {
        hibernateTemplate.save(e);
    }

    public Employee validateUser(String loginId, String password) {
        // Change: Ensure we use ?0 and ?1
        String sql = "from Employee where loginId=?0 and password=?1";
        List<?> list = hibernateTemplate.find(sql, loginId, password);

        if (list != null && !list.isEmpty()) {
            return (Employee) list.get(0);
        }
        return null;
    }

    public List<Employee> getEmployees() {
        return hibernateTemplate.loadAll(Employee.class);
    }

    // Check if Login ID Exists
    public boolean isLoginIdExists(String loginId) {
        // ERROR WAS HERE: Change '?' to '?0'
        String sql = "from Employee where loginId=?0";
        List<?> list = hibernateTemplate.find(sql, loginId);
        return list != null && !list.isEmpty();
    }
}