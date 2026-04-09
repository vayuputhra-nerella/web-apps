
package com.dao;

import com.model.Accident;
import java.util.List;

public interface AccidentDAOinterface {

    String reportAccident(Accident accident);

    List<Accident> getAllAccidents();

    boolean verifyAccident(int id);

}