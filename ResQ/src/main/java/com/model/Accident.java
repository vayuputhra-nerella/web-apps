package com.model;

public class Accident {

    private int id;
    private int reportedby;
    public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getReportedby() {
		return reportedby;
	}

	public void setReportedby(int reportedby) {
		this.reportedby = reportedby;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	private String location;
    private String description;
    private String status;
    private String photo;   


    public String getPhoto() {
        return photo;
    }

    public void setPhoto(String photo) {
        this.photo = photo;
    }

}