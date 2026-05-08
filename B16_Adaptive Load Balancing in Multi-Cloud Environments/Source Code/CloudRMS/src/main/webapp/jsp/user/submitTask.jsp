<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.crms.model.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Submit Task - CloudRMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page">
    <div class="page-title">&#128640; Submit a New Cloud Task</div>

    <% String success = (String) request.getAttribute("success"); %>
    <% String error   = (String) request.getAttribute("error"); %>
    <% if (success != null) { %>
        <div class="alert alert-success">&#10003; &nbsp;<%= success %></div>
    <% } %>
    <% if (error != null) { %>
        <div class="alert alert-error">&#10007; &nbsp;<%= error %></div>
    <% } %>

    <div style="display:flex; gap:24px; flex-wrap:wrap; align-items:flex-start;">

        <!-- Task Form -->
        <div class="form-box" style="flex:1; min-width:300px; max-width:500px;">
            <h2>Task Details</h2>
            <form method="post" action="${pageContext.request.contextPath}/user/submitTask">

                <div class="form-group">
                    <label>Task Name</label>
                    <input type="text" name="taskName"
                           placeholder="e.g. Image Processing Job" required />
                </div>

                <div class="form-group">
                    <label>Task Type</label>
                    <select name="taskType">
                        <option value="compute">Compute (CPU intensive)</option>
                        <option value="storage">Storage (read/write data)</option>
                        <option value="network">Network (data transfer)</option>
                        <option value="ml">Machine Learning</option>
                        <option value="batch">Batch Processing</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Priority Level</label>
                    <select name="priority">
                        <option value="1">Low — not urgent</option>
                        <option value="2" selected>Medium — normal</option>
                        <option value="3">High — urgent</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Load Balancing Algorithm</label>
                    <select name="algorithm" id="algoSelect" onchange="showAlgoInfo()">
                        <option value="roundrobin">Round Robin</option>
                        <option value="leastconn">Weighted Least Connection</option>
                    </select>
                    <div id="algoInfo" style="margin-top:8px; font-size:13px; color:#555;
                         background:#f0f4ff; padding:8px 12px; border-radius:5px;">
                        <strong>Round Robin:</strong> Tasks are sent to each server one by one in turn.
                        Simple and fair distribution.
                    </div>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn btn-green" style="width:100%; padding:11px;">
                        &#128640; Submit Task to Cloud
                    </button>
                </div>
            </form>
        </div>

        <!-- Active Servers Info -->
        <div class="box" style="flex:1; min-width:280px;">
            <h3>&#127760; Active Cloud Servers</h3>
            <table>
                <tr>
                    <th>Server</th>
                    <th>Location</th>
                    <th>Load</th>
                </tr>
                <%
                    List<Server> servers = (List<Server>) request.getAttribute("serverList");
                    if (servers != null && !servers.isEmpty()) {
                        for (Server s : servers) {
                            int pct = s.getLoadPercent();
                            String fc = pct >= 80 ? "high" : (pct >= 50 ? "med" : "");
                %>
                <tr>
                    <td><strong><%= s.getServerName() %></strong></td>
                    <td style="font-size:13px;"><%= s.getLocation() %></td>
                    <td>
                        <div class="progress-wrap" style="width:80px;">
                            <div class="progress-fill <%= fc %>" style="width:<%= pct %>%;"></div>
                        </div>
                        <span style="font-size:12px; margin-left:5px;"><%= pct %>%</span>
                    </td>
                </tr>
                <% } } else { %>
                <tr><td colspan="3" class="text-center" style="color:#999;">No active servers.</td></tr>
                <% } %>
            </table>
            <p style="font-size:12px; color:#888; margin-top:10px;">
                The system will automatically assign your task to the best available server
                based on the algorithm you choose.
            </p>
        </div>

    </div>
</div>

<script>
function showAlgoInfo() {
    var sel = document.getElementById('algoSelect').value;
    var box = document.getElementById('algoInfo');
    if (sel === 'leastconn') {
        box.innerHTML = '<strong>Weighted Least Connection:</strong> Your task goes to the server ' +
            'that currently has the lowest load. Best choice when servers have different loads.';
    } else {
        box.innerHTML = '<strong>Round Robin:</strong> Tasks are sent to each server one by one in turn. ' +
            'Simple and fair distribution.';
    }
}
</script>

</body>
</html>
