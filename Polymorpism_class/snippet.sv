  
class parent;                  // Parent class declaration

  virtual task send();         // Virtual task allows runtime polymorphism
    $display("Drive parent");  // Displays parent message
  endtask                      // Ends send task 
 
endclass                      // Ends parent class  


class child extends parent;    // Child class inherits parent class

  task send();                 // Overrides parent send() task
    $display("Drive child");   // Displays child message
  endtask                      // Ends send task

endclass                      // Ends child class


module test;                   // Testbench module

  parent p;                    // Parent class handle declaration
  child c;                     // Child class handle declaration

  initial begin                // Starts simulation

    p = new();                 // Creates parent object
    c = new();                 // Creates child object

    p.send();                  // Calls parent task
    c.send();                  // Calls child task

    p = c;                     // Parent handle points to child object
    p.send();                  // Calls child task because send() is virtual

  end                          // Ends initial block

endmodule                      // Ends module




















































































































































