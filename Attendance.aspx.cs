

using System;
using System.Collections.Generic;
using System.Linq;

namespace EmployeeMangmentSystem
{
    public partial class Attendance : System.Web.UI.Page
    {
    public Attendance attendance { get; set; }

        
            public int Id { get; set; }
            public string EmployeeName { get; set; }
            public string Date { get; set; }
            public string Status { get; set; } // Present / Absent
        public static List<Attendance> attList = new List<Attendance>();
        //static List<Attendance> attList = new List<Attendance>();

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
                Attendance att = new Attendance()
                {
                    Id = attList.Count + 1,
                    EmployeeName = txtEmpName.Text,
                    Date = txtDate.Text,
                    Status = ddlStatus.SelectedValue
                };

                attList.Add(att);
            }
            else
            {
                // UPDATE
                int id = Convert.ToInt32(hdnId.Value);
                Attendance att = attList.FirstOrDefault(x => x.Id == id);

                if (att != null)
                {
                    att.EmployeeName = txtEmpName.Text;
                    att.Date = txtDate.Text;
                    att.Status = ddlStatus.SelectedValue;
                }

                hdnId.Value = "";
            }

            ClearFields();
            BindGrid();
        }

        protected void gvAttendance_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditAtt")
            {
                Attendance att = attList.FirstOrDefault(x => x.Id == id);

                if (att != null)
                {
                    txtEmpName.Text = att.EmployeeName;
                    txtDate.Text = att.Date;
                    ddlStatus.SelectedValue = att.Status;
                    hdnId.Value = att.Id.ToString();
                }
            }

            if (e.CommandName == "DeleteAtt")
            {
                attList.RemoveAll(x => x.Id == id);
                BindGrid();
            }
        }

        private void BindGrid()
        {
            gvAttendance.DataSource = attList;
            gvAttendance.DataBind();
        }

        private void ClearFields()
        {
            txtEmpName.Text = "";
            txtDate.Text = "";
            ddlStatus.SelectedIndex = 0;
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}