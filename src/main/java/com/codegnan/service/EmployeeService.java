package com.codegnan.service;

import java.util.List;

import com.codegnan.model.Employee;

public interface EmployeeService {
	public Employee saveEmployee(Employee employee);
	public List<Employee> getAllEmployees();
	public Employee getEmployeeById(Long id);
	public void deleteEmployee(Long id);

}
