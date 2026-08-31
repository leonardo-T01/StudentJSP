package modelo;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class StudentBean {

    private String name;
    private String birthDate;

    public StudentBean() {
        name = "";
        birthDate = "";
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getBirthDate() {
        return birthDate;
    }

    public void setBirthDate(String birthDate) {
        this.birthDate = birthDate;
    }

    public int getAge() {

        if (birthDate == null || birthDate.trim().isEmpty()) {
            return 0;
        }

        try {

            SimpleDateFormat format =
                    new SimpleDateFormat("yyyy-MM-dd");

            format.setLenient(false);

            Date dateOfBirth = format.parse(birthDate);
            Date today = new Date();

            java.util.Calendar birth =
                    java.util.Calendar.getInstance();

            java.util.Calendar current =
                    java.util.Calendar.getInstance();

            birth.setTime(dateOfBirth);
            current.setTime(today);

            int age =
                    current.get(java.util.Calendar.YEAR)
                    - birth.get(java.util.Calendar.YEAR);

            if (current.get(java.util.Calendar.MONTH)
                    < birth.get(java.util.Calendar.MONTH)
                    ||
                    (current.get(java.util.Calendar.MONTH)
                    == birth.get(java.util.Calendar.MONTH)
                    &&
                    current.get(java.util.Calendar.DAY_OF_MONTH)
                    < birth.get(java.util.Calendar.DAY_OF_MONTH))) {

                age--;
            }

            return age;

        } catch (ParseException e) {
            return 0;
        }
    }
}