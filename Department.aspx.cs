

using EmployeeMangmentSystem;
using System;
using System.Collections.Generic;
using System.Linq;

namespace EmployeeMangmentSystem
{
 
    public partial class Department : System.Web.UI.Page
    {
        public Department department { get; set; }
        //public class Department
   
            public int Id { get; set; }
            public string DepartmentName { get; set; }
            public string Location { get; set; }

        public static List<Department> deptList = new List<Department>();
        //static List<Department> deptList = new List<Department>();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Login check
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
                Department dept = new Department()
                {
                    Id = deptList.Count + 1,
                    DepartmentName = txtDeptName.Text,
                    Location = txtLocation.Text
                };

                deptList.Add(dept);
            }
            else
            {
                // UPDATE
                int id = Convert.ToInt32(hdnId.Value);
                Department dept = deptList.FirstOrDefault(x => x.Id == id);

                if (dept != null)
                {
                    dept.DepartmentName = txtDeptName.Text;
                    dept.Location = txtLocation.Text;
                }

                hdnId.Value = "";
            }

            ClearFields();
            BindGrid();
        }

        protected void gvDepartment_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditDept")
            {
                Department dept = deptList.FirstOrDefault(x => x.Id == id);

                if (dept != null)
                {
                    txtDeptName.Text = dept.DepartmentName;
                    txtLocation.Text = dept.Location;
                    hdnId.Value = dept.Id.ToString();
                }
            }

            if (e.CommandName == "DeleteDept")
            {
                deptList.RemoveAll(x => x.Id == id);
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvDepartment.DataSource = deptList;
            gvDepartment.DataBind();
        }

        private void ClearFields()
        {
            txtDeptName.Text = "";
            txtLocation.Text = "";
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}