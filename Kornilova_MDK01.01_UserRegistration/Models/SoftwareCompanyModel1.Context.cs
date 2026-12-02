namespace Kornilova_MDK01._01_UserRegistration.Models
{
    using System;
    using System.Data.Entity;
    using System.Data.Entity.Infrastructure;
    
    public partial class РазработкаПОEntities : DbContext
    {
        public РазработкаПОEntities()
            : base("name=РазработкаПОEntities")
        {
        }
    
        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            throw new UnintentionalCodeFirstException();
        }
    
        public virtual DbSet<Client> Client { get; set; }
        public virtual DbSet<Contract> Contract { get; set; }
        public virtual DbSet<Employee> Employee { get; set; }
        public virtual DbSet<Estimate> Estimate { get; set; }
        public virtual DbSet<Position> Position { get; set; }
        public virtual DbSet<Project> Project { get; set; }
        public virtual DbSet<ProjectAssignment> ProjectAssignment { get; set; }
        public virtual DbSet<Reporting> Reporting { get; set; }
        public virtual DbSet<Role> Role { get; set; }
        public virtual DbSet<SoftwareProduct> SoftwareProduct { get; set; }
        public virtual DbSet<sysdiagrams> sysdiagrams { get; set; }
        public virtual DbSet<TaxPayment> TaxPayment { get; set; }
        public virtual DbSet<TechnicalTask> TechnicalTask { get; set; }
        public virtual DbSet<User> User { get; set; }
    }
}
