
using EmployeeMangmentSystem;
using System;
using System.Collections.Generic;

namespace EmployeeMangmentSystem
{
    public partial class Report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {            // 🔐 Login check
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadReports();
            }
        }


        protected void LoadReports()
        {
            try
            {
                gvEmployee.DataSource = EmployeeMangmentSystem.Employee.empList;
                gvEmployee.DataBind();

                gvDepartment.DataSource = EmployeeMangmentSystem.Department.deptList;
                gvDepartment.DataBind();

                gvAttendance.DataSource = EmployeeMangmentSystem.Attendance.attList;
                gvAttendance.DataBind();

                gvSalary.DataSource = EmployeeMangmentSystem.Salary.salList;
                gvSalary.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }

        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}
