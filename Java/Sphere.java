package org.gvp.dcs.shapes;

public class Sphere 
{
    private double radius;

    // Constructor
    public Sphere(double radius) 
    {
        this.radius = radius;
    }

    // Method to calculate Volume: (4/3) * π * r^3
    public double volume() 
    {
        return (4.0 / 3.0) * Math.PI * Math.pow(radius, 3);
    }

    // Method to calculate Surface Area: 4 * π * r^2
    public double surfaceArea() 
    {
        return 4.0 * Math.PI * Math.pow(radius, 2);
    }
}