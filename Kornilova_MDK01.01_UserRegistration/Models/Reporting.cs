namespace Kornilova_MDK01._01_UserRegistration.Models
{
    using System;
    using System.Collections.Generic;
    
    public partial class Reporting
    {
        public int ReportID { get; set; }
        public string StatisticsBody { get; set; }
        public string Period { get; set; }
        public System.DateTime SubmitDate { get; set; }
        public Nullable<decimal> Amount { get; set; }
    }
}
