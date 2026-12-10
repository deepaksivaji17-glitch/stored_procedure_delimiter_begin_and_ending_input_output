use sjd_hospital;

 delimiter //
 create procedure get_employees()
 begin
 select*from employees;
 end//
 delimiter ;
 
 call get_employees();
 
 
 delimiter //
 create procedure get_employees_by_id(in id int)
 begin
 select*from employees
 where e_id=id;
 end//
 delimiter ;
 
 call get_employees_by_id(3); 
 
 -- multiple input
 
  delimiter //
 create procedure get_employees_by_id(in id int , in age int)
 begin
 select*from employees
 where e_id=id and age =e_age;
 end//
 delimiter ;
 
 call get_employees_by_id(4,30);
 
 drop procedure get_employees_by_id;
 
 call get_employees_by_id(3,43);
 
  call get_employees_by_id(4,30);
  
  
  delimiter //
  create procedure count_employees(out e_count int)
  begin
  select count(name)
  into e_count
  from employees;
  end //
  delimiter ;
  
  call count_employees(@e_count);
  select @e_count;
  
  
  
  
  
  
  
  
  
  
  
  
  
  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 