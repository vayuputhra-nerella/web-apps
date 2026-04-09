package com.dao;

import java.util.List;
import com.model.Accident;

public interface VolunteerDAOinterface {

	public List<Accident> getActiveAccidents();

	public boolean assignVolunteer(int accidentId, int volunteerId);

	public List<Accident> getMyAssignedAccidents(int volunteerId);

	public boolean markFirstAidDone(int accidentId);
}