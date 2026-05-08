package com.crms.model;

public class Server {
    private int    serverId;
    private String serverName;
    private String ipAddress;
    private String location;
    private String provider;
    private int    capacity;
    private int    currentLoad;
    private String status;

    public Server() {}

    public Server(int serverId, String serverName, String ipAddress,
                  String location, String provider, int capacity, int currentLoad, String status) {
        this.serverId    = serverId;
        this.serverName  = serverName;
        this.ipAddress   = ipAddress;
        this.location    = location;
        this.provider    = provider;
        this.capacity    = capacity;
        this.currentLoad = currentLoad;
        this.status      = status;
    }

    public int    getServerId()                   { return serverId; }
    public void   setServerId(int serverId)       { this.serverId = serverId; }

    public String getServerName()                        { return serverName; }
    public void   setServerName(String serverName)       { this.serverName = serverName; }

    public String getIpAddress()                         { return ipAddress; }
    public void   setIpAddress(String ipAddress)         { this.ipAddress = ipAddress; }

    public String getLocation()                          { return location; }
    public void   setLocation(String location)           { this.location = location; }

    public String getProvider()                          { return provider; }
    public void   setProvider(String provider)           { this.provider = provider; }

    public int    getCapacity()                          { return capacity; }
    public void   setCapacity(int capacity)              { this.capacity = capacity; }

    public int    getCurrentLoad()                       { return currentLoad; }
    public void   setCurrentLoad(int currentLoad)        { this.currentLoad = currentLoad; }

    public String getStatus()                            { return status; }
    public void   setStatus(String status)               { this.status = status; }

    // Helper: get load percentage
    public int getLoadPercent() {
        if (capacity == 0) return 0;
        return (currentLoad * 100) / capacity;
    }
}
