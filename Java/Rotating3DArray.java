import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class Rotating3DArray extends JPanel implements MouseListener, MouseMotionListener, MouseWheelListener, ActionListener 
{
    private final int[][][] cube = new int[3][3][3];
    
    // Rotation angles
    private double angleX = 0.4;
    private double angleY = 0.6;
    
    // Mouse drag tracking
    private int prevMouseX;
    private int prevMouseY;
    
    // Zoom and Animation controls
    private double zoomScale = 1.0;
    private boolean autoRotate = true;
    private final Timer timer;

    public Rotating3DArray() 
    {
        // Populate 3x3x3 array with numbers 1 to 27
        int val = 1;
        for (int i = 0; i < 3; i++) 
        {
            for (int j = 0; j < 3; j++) 
            {
                for (int k = 0; k < 3; k++) 
                {
                    cube[i][j][k] = val++;
                }
            }
        }

        // Attach mouse event listeners
        addMouseListener(this);
        addMouseMotionListener(this);
        addMouseWheelListener(this);

        // ~60 FPS animation timer
        timer = new Timer(16, this);
        timer.start();
    }

    @Override
    public void actionPerformed(ActionEvent e) 
    {
        if (autoRotate) 
        {
            angleY += 0.008; // Smooth ambient rotation
            repaint();
        }
    }

    @Override
    protected void paintComponent(Graphics g) 
    {
        super.paintComponent(g);
        Graphics2D g2d = (Graphics2D) g;
        g2d.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);

        // Background
        g2d.setColor(new Color(18, 22, 30));
        g2d.fillRect(0, 0, getWidth(), getHeight());

        int centerX = getWidth() / 2;
        int centerY = getHeight() / 2;
        double spacing = 75 * zoomScale; // Grid spacing adjusted by zoom

        // Render 27 voxels
        for (int i = 0; i < 3; i++) 
        {
            for (int j = 0; j < 3; j++) 
            {
                for (int k = 0; k < 3; k++) 
                {
                    // Center grid coordinates around (0,0,0)
                    double x = (k - 1) * spacing;
                    double y = (j - 1) * spacing;
                    double z = (i - 1) * spacing;

                    // 1. Rotation on X-axis
                    double y1 = y * Math.cos(angleX) - z * Math.sin(angleX);
                    double z1 = y * Math.sin(angleX) + z * Math.cos(angleX);

                    // 2. Rotation on Y-axis
                    double x2 = x * Math.cos(angleY) + z1 * Math.sin(angleY);
                    double z2 = -x * Math.sin(angleY) + z1 * Math.cos(angleY);

                    // Perspective Projection
                    double distance = 500;
                    double perspective = distance / (distance + z2);
                    int screenX = (int) (centerX + x2 * perspective);
                    int screenY = (int) (centerY + y1 * perspective);
                    int nodeSize = (int) (38 * perspective * zoomScale);

                    // Color code layers (i = 0, 1, 2)
                    if (i == 0) g2d.setColor(new Color(0, 220, 255, 200));      // Cyan (Front)
                    else if (i == 1) g2d.setColor(new Color(255, 0, 180, 200)); // Magenta (Middle)
                    else g2d.setColor(new Color(255, 200, 0, 200));             // Yellow (Back)

                    // Draw voxel node
                    g2d.fillOval(screenX - nodeSize / 2, screenY - nodeSize / 2, nodeSize, nodeSize);
                    
                    // Outer ring outline
                    g2d.setColor(Color.WHITE);
                    g2d.setStroke(new BasicStroke(1.5f));
                    g2d.drawOval(screenX - nodeSize / 2, screenY - nodeSize / 2, nodeSize, nodeSize);

                    // Draw array element value inside voxel
                    g2d.setColor(Color.BLACK);
                    g2d.setFont(new Font("SansSerif", Font.BOLD, Math.max(10, (int)(13 * perspective * zoomScale))));
                    String valStr = String.valueOf(cube[i][j][k]);
                    FontMetrics fm = g2d.getFontMetrics();
                    g2d.drawString(valStr, screenX - fm.stringWidth(valStr) / 2, screenY + fm.getAscent() / 4);
                }
            }
        }
    }

    // --- MOUSE CONTROLS ---

    @Override
    public void mousePressed(MouseEvent e) {
        prevMouseX = e.getX();
        prevMouseY = e.getY();
    }

    @Override
    public void mouseDragged(MouseEvent e) {
        int dx = e.getX() - prevMouseX;
        int dy = e.getY() - prevMouseY;

        // Drag horizontal -> Rotate Y-axis | Drag vertical -> Rotate X-axis
        angleY += dx * 0.01;
        angleX += dy * 0.01;

        prevMouseX = e.getX();
        prevMouseY = e.getY();

        repaint();
    }

    @Override
    public void mouseWheelMoved(MouseWheelEvent e) {
        // Zoom in/out using mouse scroll wheel
        if (e.getWheelRotation() < 0) {
            zoomScale = Math.min(2.5, zoomScale * 1.1); // Zoom in
        } else {
            zoomScale = Math.max(0.4, zoomScale / 1.1); // Zoom out
        }
        repaint();
    }

    public void toggleAutoRotate() {
        this.autoRotate = !this.autoRotate;
    }

    // Unused event listeners required by interfaces
    @Override public void mouseClicked(MouseEvent e) {}
    @Override public void mouseReleased(MouseEvent e) {}
    @Override public void mouseEntered(MouseEvent e) {}
    @Override public void mouseExited(MouseEvent e) {}
    @Override public void mouseMoved(MouseEvent e) {}

    // --- MAIN LAUNCHER ---

    public static void main(String[] args) 
    {
        JFrame frame = new JFrame("Interactive 3D Array Visualizer");
        Rotating3DArray panel = new Rotating3DArray();

        // Control Panel UI
        JPanel controlPanel = new JPanel();
        controlPanel.setBackground(new Color(30, 35, 45));

        JButton toggleBtn = new JButton("Toggle Auto-Rotate");
        toggleBtn.addActionListener(e -> panel.toggleAutoRotate());
        
        JLabel infoLabel = new JLabel(" | Controls: Click & Drag to Rotate | Scroll Wheel to Zoom");
        infoLabel.setForeground(Color.LIGHT_GRAY);

        controlPanel.add(toggleBtn);
        controlPanel.add(infoLabel);

        frame.setLayout(new BorderLayout());
        frame.add(panel, BorderLayout.CENTER);
        frame.add(controlPanel, BorderLayout.SOUTH);

        frame.setSize(750, 750);
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        frame.setLocationRelativeTo(null);
        frame.setVisible(true);
    }
}