package org.gvp.dcs.shapes;

public class Cube 
{
    private double side;

    // Constructor
    public Cube(double side)
    {
        this.side = side;
    }

    // Method to calculate Volume: side^3
    public double volume() 
    {
        return Math.pow(side, 3);
    }

    // Method to calculate Surface Area: 6 * side^2
    public double calculateSurfaceArea() 
    {
        return 6.0 * Math.pow(side, 2);
    }
}