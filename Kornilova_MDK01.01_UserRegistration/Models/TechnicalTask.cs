namespace Kornilova_MDK01._01_UserRegistration.Models
{
    using System;
    using System.Collections.Generic;
    
    public partial class TechnicalTask
    {
        public int TaskID { get; set; }
        public string Number { get; set; }
        public Nullable<System.DateTime> ApproveDate { get; set; }
        public string Description { get; set; }
        public int ProjectID { get; set; }
    
        public virtual Project Project { get; set; }
    }
}
