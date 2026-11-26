namespace Kornilova_MDK01._01_UserRegistration.Models
{
    using System;
    using System.Collections.Generic;
    
    public partial class SoftwareProduct
    {
        public int ProductID { get; set; }
        public string Name { get; set; }
        public string Version { get; set; }
        public Nullable<System.DateTime> ReleaseDate { get; set; }
        public int ProjectID { get; set; }
    
        public virtual Project Project { get; set; }
    }
}
