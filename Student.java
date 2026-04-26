package com.gqt;

import javax.persistence.*;

@Entity
@Table(name = "student")
public class Student {

    @Id
    @Column(name = "sid")
    private int sid;

    @Column(name = "sname")
    private String sname;

    @Column(name = "gender")
    private String gender;

    @Column(name = "city")
    private String city;

    @Column(name = "course")
    private String course;

    @Column(name = "amount")
    private float amount;

    // Default Constructor
    public Student() {
    }

    // Constructor WITHOUT sid (BEST PRACTICE)
    public Student(String sname, String gender, String city, String course, float amount) {
        this.sname = sname;
        this.gender = gender;
        this.city = city;
        this.course = course;
        this.amount = amount;
    }

    // Getters and Setters
    public int getSid() {
        return sid;
    }

    public void setSid(int sid) {
        this.sid = sid;
    }

    public String getSname() {
        return sname;
    }

    public void setSname(String sname) {
        this.sname = sname;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public float getAmount() {
        return amount;
    }

    public void setAmount(float amount) {
        this.amount = amount;
    }
}