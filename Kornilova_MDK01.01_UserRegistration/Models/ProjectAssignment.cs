namespace Kornilova_MDK01._01_UserRegistration.Models
{
    using System;
    using System.Collections.Generic;
    
    public partial class ProjectAssignment
    {
        public int AssignmentID { get; set; }
        public int EmployeeID { get; set; }
        public int ProjectID { get; set; }
        public string Role { get; set; }
        public Nullable<int> Hours { get; set; }
        public Nullable<System.DateTime> StartDate { get; set; }
        public Nullable<System.DateTime> EndDate { get; set; }
    
        public virtual Employee Employee { get; set; }
        public virtual Project Project { get; set; }
    }
}
