namespace db;
 
entity employee_details  {
  key ID : Integer;
  name : String(20);
  role : String(20);
  department : String(111);
  salary : Decimal;  
  projects : Association to many employee_projects on projects.employee = $self;
}
 
entity employee_projects {
  key projectID : Integer;
  projectName : String(50);
  startDate : Date;
  endDate : Date;
  employee : Association to employee_details;
 
}