

using EmployeeMangmentSystem;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Xml.Linq;

namespace EmployeeMangmentSystem
{
   
    public partial class Employee : System.Web.UI.Page
    {
        public static List<Employee> empList = new List<Employee>();
        //static List<Employee> empList = new List<Employee>();

        public Employee employee { get; set; }
        public int Id { get; set; }
        public string Name { get; set; }
        public string Department { get; set; }
        public string Email { get; set; }
        public string Salary { get; set; }
        

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (hdnId.Value == "")
            {
                // ADD
                Employee emp = new Employee()
                {
                    Id = empList.Count + 1,
                    Name = txtName.Text,
                    Department = txtDept.Text,
                    Email = txtEmail.Text,
                    Salary = txtSalary.Text
                };

                empList.Add(emp);
            }
            else
            {
                // UPDATE
                int id = Convert.ToInt32(hdnId.Value);
                Employee emp = empList.FirstOrDefault(x => x.Id == id);

                if (emp != null)
                {
                    emp.Name = txtName.Text;
                    emp.Department = txtDept.Text;
                    emp.Email = txtEmail.Text;
                    emp.Salary = txtSalary.Text;
                }

                hdnId.Value = "";
            }

            ClearFields();
            BindGrid();
        }

        protected void gvEmployee_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditEmp")
            {
                Employee emp = empList.FirstOrDefault(x => x.Id == id);

                if (emp != null)
                {
                    txtName.Text = emp.Name;
                    txtDept.Text = emp.Department;
                    txtEmail.Text = emp.Email;
                    txtSalary.Text = emp.Salary;
                    hdnId.Value = emp.Id.ToString();
                }
            }

            if (e.CommandName == "DeleteEmp")
            {
                empList.RemoveAll(x => x.Id == id);
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvEmployee.DataSource = empList;
            gvEmployee.DataBind();
        }

        private void ClearFields()
        {
            txtName.Text = "";
            txtDept.Text = "";
            txtEmail.Text = "";
            txtSalary.Text = "";
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}