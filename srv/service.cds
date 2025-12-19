using db  from '../db/sechma';


service MyService @(requires: 'authenticated-user'){

  @odata.draft.enabled:true
  @restrict: [
      { grant: '*', to: 'Admin' },
    { grant: 'READ', to: 'ReadOnly' }
  ]

    entity employee_detail as projection on db.employee_details;

    @restrict: [
    { grant: '*', to: 'Admin' },
    { grant: '*', to: 'ProjectUser' },
    { grant: 'READ', to: 'ReadOnly' }
  ]
    entity employee_projects as projection on db.employee_projects;

}