<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AuditConsole.aspx.cs" Inherits="AuditConsole.AuditConsole" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" />

    <!-- Select2 CSS -->
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" />

    <!-- Select2 Bootstrap Theme -->
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/select2-bootstrap4-theme@1.5.2/dist/select2-bootstrap4.min.css" />

    <!-- DateRangePicker CSS -->
    <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/daterangepicker/daterangepicker.css" />

    <!-- jQuery -->
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.min.js"></script>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Moment -->
    <script src="https://cdn.jsdelivr.net/momentjs/latest/moment.min.js"></script>

    <!-- DateRangePicker -->
    <script src="https://cdn.jsdelivr.net/npm/daterangepicker/daterangepicker.min.js"></script>

    <!-- Select2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

    <!-- Toastr CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.css">
    <!-- Toastr JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/toastr.min.js"></script>

    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.8/css/jquery.dataTables.min.css">
    <script src="https://cdn.datatables.net/1.13.8/js/jquery.dataTables.min.js"></script>

</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="content mt-5">
        <div class="container">
            <div class="card">
                <div class="card-header">
                    <button type="button" class="btn btn-info" id="add-modal" data-toggle="modal" data-target="#addEditAuditModal">
                        <i class="fas fa-plus-circle"></i>&nbsp;Add Audit
                    </button>
                </div>
                <div class="card-body">
                    <!-- Audit Modal -->
                    <div class="modal fade" id="addEditAuditModal" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
                        <div class="modal-dialog modal-lg">
                            <div class="modal-content">
                                <!-- Modal Header -->
                                <div class="modal-header bg-info">
                                    <h5 class="modal-title text-white" id="modal-title">Add Audit</h5>
                                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                        <span aria-hidden="true">&times;</span>
                                    </button>
                                </div>
                                <!-- Modal Body -->
                                <div class="modal-body">
                                    <div class="card">
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col-md-4">
                                                    <div class="form-group">
                                                        <label class="control-label font-weight-bold">Occurred Time <span class="text-danger">*</span></label>
                                                        <asp:TextBox runat="server" ID="OccurredDate" ClientIDMode="Static" CssClass="form-control float-right" />
                                                    </div>
                                                </div>
                                                <div class="col-md-4">
                                                    <div class="form-group">
                                                        <label class="control-label font-weight-bold">Username</label>
                                                        <input type="text" id="txtUsername" class="form-control" placeholder="eg. Mr. Alex" />
                                                    </div>
                                                </div>
                                                <div class="col-md-4">
                                                    <div class="form-group">
                                                        <label class="control-label font-weight-bold">Source IP <span class="text-danger">*</span></label>
                                                        <input type="text" id="txtSourceIP" class="form-control" placeholder="eg. 110.119.22.2" />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div class="form-group">
                                                        <label class="control-label font-weight-bold">Event Type <span class="text-danger">*</span></label>
                                                        <asp:DropDownList ID="ddlEventType" ClientIDMode="Static" runat="server" CssClass="form-control">
                                                            <asp:ListItem Value="NA">SELECT A EVENT TYPE</asp:ListItem>
                                                            <asp:ListItem Value="LOGIN">LOGIN</asp:ListItem>
                                                            <asp:ListItem Value="TOKEN_VALIDATION">TOKEN_VALIDATION</asp:ListItem>
                                                            <asp:ListItem Value="PASSWORD_RESET">PASSWORD_RESET</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div class="form-group">
                                                        <label class="control-label font-weight-bold">Outcome <span class="text-danger">*</span></label>
                                                        <asp:DropDownList ID="ddlOutcome" ClientIDMode="Static" runat="server" CssClass="form-control">
                                                            <asp:ListItem Value="NA">SELECT A OUTCOME</asp:ListItem>
                                                            <asp:ListItem Value="SUCCESS">SUCCESS</asp:ListItem>
                                                            <asp:ListItem Value="FAIL">FAIL</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="form-group">
                                                        <label class="control-label font-weight-bold">Message</label>
                                                        <asp:TextBox ID="txtMessage" ClientIDMode="Static" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="eg. Write message here"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- Modal Footer -->
                                <div class="modal-footer">
                                    <button type="button" data-id="0" id="btn-save" class="btn btn-info">
                                        <i class="fas fa-save"></i>&nbsp; Save
                                    </button>
                                    <button type="button" class="btn btn-danger" data-dismiss="modal">
                                        <i class="fas fa-times-circle"></i>&nbsp;Close
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Audit Table -->
                    <div class="table-responsive">
                        <table id="Audit-table" class="table table-sm text-sm table-bordered table-striped">
                            <thead class="bg-info text-sm text-white text-center">
                                <tr>
                                    <th>SL #</th>
                                    <th>Event ID</th>
                                    <th>Occurred UTC</th>
                                    <th>Username</th>
                                    <th>Source IP</th>
                                    <th>Event Type</th>
                                    <th>Outcome</th>
                                    <th>Message</th>
                                    <th>Created UTC</th>
                                </tr>
                            </thead>
                            <tbody>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>
    </section>


    <script>
        $(document).ready(function () {

            $('#OccurredDate').daterangepicker({
                singleDatePicker: true,
                showDropdowns: true,
                autoUpdateInput: true,
                startDate: moment().subtract(1, 'days'),
                timePicker: true,
                startDate: moment().startOf('hour'),
                endDate: moment().startOf('hour').add(32, 'hour'),
                locale: {
                    format: 'YYYY-MM-DD hh:mm A'
                }
            });


        });
    </script>



    <script>
        $(document).ready(function () {           

            // Save button click event
            $("#btn-save").on("click", function () {
                var obj = {
                    EventId: parseInt($(this).attr('data-id')),
                    OccurredUtc: $("#OccurredDate").val(),
                    Username: $("#txtUsername").val(),
                    SourceIP: $("#txtSourceIP").val(),
                    EventType: $("#ddlEventType option:selected").val(),
                    Outcome: $("#ddlOutcome option:selected").val(),
                    Message: $("#txtMessage").val(),

                };

                // Validate input fields
                if (obj.SourceIP === '' || obj.EventType === 'NA' || obj.Outcome === 'NA') {
                    toastr.error("Fill up the required fields!", "Error");
                } else {
                    // Call the save function
                    saveAudit(obj);
                }
            });

            // Function to save the department
            function saveAudit(obj) {
                $.post('<%=Page.ResolveUrl("~/WebServices/AuditEventService.asmx/InsertUpdate_AuditEvents")%>',
                    { auditEvent: JSON.stringify(obj) },
                    function (data, status, xhr) {
                        // Handle success response
                        if (status === 'success') {
                            //  reLoadDepartmentTable();
                            $('#addEditAuditModal').modal('hide');
                            toastr.success(obj.Id === 0 ? "Data saved successfully!" : "Data updated successfully!", "Success");
                            resetAuditData();

                        } else {
                            toastr.error("Something went wrong.", "Error");
                        }
                    }
                ).fail(function () {
                    // Handle any AJAX error
                    toastr.error("Error occurred while saving data.", "Error");
                });
            }


            function resetAuditData() {
                $("#txtUsername, #txtSourceIP, #txtMessage").val('');
                $('#ddlEventType, #ddlOutcome').val('NA');
            }



        });


        function reLoadAuditTable() {
            loadAuditTable.page('first').draw();
        }


        var loadAuditTable = $('#Audit-table').DataTable({
            "processing": true,
            "serverSide": true,
            "ajax": {
                "url": '<%= Page.ResolveUrl("~/WebServices/AuditEventService.asmx/GetAll_AuditEvents")%>',
                "type": "POST",
                "dataType": "json",
                "data": function (d) {
                    return {
                        iDisplayLength: d.length,
                        iDisplayStart: d.start,
                        iSortCol_0: d.order[0].column,
                        iSortDir_0: d.order[0].dir,
                        sSearch: d.search.value
                    };
                }
            },
            "columns": [
                { "data": "RowNum", "class": "text-center" },
                { "data": "EventId", "class": "text-center" },
                //{ "data": "OccurredUtc", "class": "text-center" },
                {
                    "data": "OccurredUtc",
                    "class": "text-center",
                    "render": function (data) {
                        if (!data) return "";
                        let timestamp = data.match(/\d+/);
                        if (!timestamp) return "";

                        let date = new Date(parseInt(timestamp[0]));

                        let yyyy = date.getFullYear();
                        let mm = String(date.getMonth() + 1).padStart(2, '0');
                        let dd = String(date.getDate()).padStart(2, '0');

                        let hours = date.getHours();
                        let minutes = String(date.getMinutes()).padStart(2, '0');

                        let ampm = hours >= 12 ? 'PM' : 'AM';

                        hours = hours % 12;
                        hours = hours ? hours : 12; // 0 becomes 12

                        hours = String(hours).padStart(2, '0');

                        return `${yyyy}-${mm}-${dd} ${hours}:${minutes} ${ampm}`;
                    }
                },
                { "data": "Username", "class": "text-center" },
                { "data": "SourceIP", "class": "text-center" },
                { "data": "EventType", "class": "text-center" },
                { "data": "Outcome", "class": "text-center" },
                { "data": "Message", "class": "text-center" },
                //{ "data": "CreatedUtc", "class": "text-center" },
                {
                    "data": "CreatedUtc",
                    "class": "text-center",
                    "render": function (data) {
                        if (!data) return "";
                        let timestamp = data.match(/\d+/);
                        if (!timestamp) return "";

                        let date = new Date(parseInt(timestamp[0]));

                        let yyyy = date.getFullYear();
                        let mm = String(date.getMonth() + 1).padStart(2, '0');
                        let dd = String(date.getDate()).padStart(2, '0');

                        let hours = date.getHours();
                        let minutes = String(date.getMinutes()).padStart(2, '0');

                        let ampm = hours >= 12 ? 'PM' : 'AM';

                        hours = hours % 12;
                        hours = hours ? hours : 12; // 0 becomes 12

                        hours = String(hours).padStart(2, '0');

                        return `${yyyy}-${mm}-${dd} ${hours}:${minutes} ${ampm}`;
                    }
                }

            ]
        });    

</script>
</asp:Content>
