package com.crms.model;

public class Task {
    private int    taskId;
    private String taskName;
    private String taskType;
    private int    priority;
    private int    userId;
    private int    serverId;
    private String algorithm;
    private String status;
    private String submittedAt;

    // Extra fields for display (joined from other tables)
    private String serverName;
    private String username;

    public Task() {}

    public int    getTaskId()                    { return taskId; }
    public void   setTaskId(int taskId)          { this.taskId = taskId; }

    public String getTaskName()                        { return taskName; }
    public void   setTaskName(String taskName)         { this.taskName = taskName; }

    public String getTaskType()                        { return taskType; }
    public void   setTaskType(String taskType)         { this.taskType = taskType; }

    public int    getPriority()                        { return priority; }
    public void   setPriority(int priority)            { this.priority = priority; }

    public int    getUserId()                          { return userId; }
    public void   setUserId(int userId)                { this.userId = userId; }

    public int    getServerId()                        { return serverId; }
    public void   setServerId(int serverId)            { this.serverId = serverId; }

    public String getAlgorithm()                       { return algorithm; }
    public void   setAlgorithm(String algorithm)       { this.algorithm = algorithm; }

    public String getStatus()                          { return status; }
    public void   setStatus(String status)             { this.status = status; }

    public String getSubmittedAt()                     { return submittedAt; }
    public void   setSubmittedAt(String submittedAt)   { this.submittedAt = submittedAt; }

    public String getServerName()                      { return serverName; }
    public void   setServerName(String serverName)     { this.serverName = serverName; }

    public String getUsername()                        { return username; }
    public void   setUsername(String username)         { this.username = username; }

    public String getPriorityLabel() {
        if (priority == 3) return "High";
        if (priority == 2) return "Medium";
        return "Low";
    }
}
