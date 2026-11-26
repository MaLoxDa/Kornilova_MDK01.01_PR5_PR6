namespace Kornilova_MDK01._01_UserRegistration.Models
{
    using System;
    using System.Collections.Generic;
    
    public partial class TaxPayment
    {
        public int PaymentID { get; set; }
        public string TaxAuthority { get; set; }
        public decimal Amount { get; set; }
        public System.DateTime PaymentDate { get; set; }
        public string Description { get; set; }
    }
}
