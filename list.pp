program LinkedListDemo;

type
  PNode = ^TNode;
  TNode = record
    data: Integer;
    next: PNode;
  end;

  TLinkedList = record
    head: PNode;
    size: Integer;
  end;

{ Initialize the list }
procedure InitLinkedList(var list: TLinkedList);
begin
  list.head := nil;
  list.size := 0;
end;

{ Check if list is empty }
function IsLinkedListEmpty(list: TLinkedList): Boolean;
begin
  IsLinkedListEmpty := (list.head = nil);
end;

{ Create a new node }
function CreateNode(value: Integer): PNode;
var
  newNode: PNode;
begin
  New(newNode);
  newNode^.data := value;
  newNode^.next := nil;
  CreateNode := newNode;
end;

{ Traverse and display the list }
procedure TraverseLinkedList(list: TLinkedList);
var
  current: PNode;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty');
    Exit;
  end;
  
  Write('List elements: ');
  current := list.head;
  while current <> nil do
  begin
    Write(current^.data, ' ');
    current := current^.next;
  end;
  WriteLn;
  WriteLn('List size: ', list.size);
end;

{ Insert at beginning }
procedure InsertAtBeginningLinkedList(var list: TLinkedList; value: Integer);
var
  newNode: PNode;
begin
  newNode := CreateNode(value);
  newNode^.next := list.head;
  list.head := newNode;
  list.size := list.size + 1;
  WriteLn('Inserted ', value, ' at beginning');
end;

{ Insert at end }
procedure InsertAtEndLinkedList(var list: TLinkedList; value: Integer);
var
  newNode, current: PNode;
begin
  newNode := CreateNode(value);
  
  if IsLinkedListEmpty(list) then
    list.head := newNode
  else
  begin
    current := list.head;
    while current^.next <> nil do
      current := current^.next;
    current^.next := newNode;
  end;
  
  list.size := list.size + 1;
  WriteLn('Inserted ', value, ' at end');
end;

{ Insert at specific position }
procedure InsertAtPositionLinkedList(var list: TLinkedList; value: Integer; position: Integer);
var
  newNode, current, prev: PNode;
  i: Integer;
begin
  if (position < 1) or (position > list.size + 1) then
  begin
    WriteLn('Invalid position');
    Exit;
  end;
  
  if position = 1 then
    InsertAtBeginningLinkedList(list, value)
  else
  begin
    newNode := CreateNode(value);
    current := list.head;
    prev := nil;
    
    { Traverse to the position }
    for i := 1 to position - 1 do
    begin
      prev := current;
      current := current^.next;
    end;
    
    { Insert the node }
    prev^.next := newNode;
    newNode^.next := current;
    
    list.size := list.size + 1;
    WriteLn('Inserted ', value, ' at position ', position);
  end;
end;

{ Delete from beginning }
procedure DeleteFromBeginningLinkedList(var list: TLinkedList);
var
  temp: PNode;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  temp := list.head;
  WriteLn('Deleted ', temp^.data, ' from beginning');
  list.head := list.head^.next;
  Dispose(temp);
  list.size := list.size - 1;
end;

{ Delete from end }
procedure DeleteFromEndLinkedList(var list: TLinkedList);
var
  current, prev: PNode;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  if list.head^.next = nil then { Only one element }
  begin
    WriteLn('Deleted ', list.head^.data, ' from end');
    Dispose(list.head);
    list.head := nil;
  end
  else
  begin
    current := list.head;
    prev := nil;
    
    { Traverse to the last node }
    while current^.next <> nil do
    begin
      prev := current;
      current := current^.next;
    end;
    
    WriteLn('Deleted ', current^.data, ' from end');
    prev^.next := nil;
    Dispose(current);
  end;
  
  list.size := list.size - 1;
end;

{ Delete from specific position }
procedure DeleteFromPositionLinkedList(var list: TLinkedList; position: Integer);
var
  current, prev: PNode;
  i: Integer;
begin
  if IsLinkedListEmpty(list) then
  begin
    WriteLn('List is empty. Cannot delete.');
    Exit;
  end;
  
  if (position < 1) or (position > list.size) then
  begin
    WriteLn('Invalid position');
    Exit;
  end;
  
  if position = 1 then
    DeleteFromBeginningLinkedList(list)
  else
  begin
    current := list.head;
    prev := nil;
    
    { Traverse to the position }
    for i := 1 to position - 1 do
    begin
      prev := current;
      current := current^.next;
    end;
    
    WriteLn('Deleted ', current^.data, ' from position ', position);
    prev^.next := current^.next;
    Dispose(current);
    list.size := list.size - 1;
  end;
end;

{ Search for an element }
function SearchLinkedList(list: TLinkedList; value: Integer): Integer;
var
  current: PNode;
  position: Integer;
begin
  current := list.head;
  position := 1;
  
  while current <> nil do
  begin
    if current^.data = value then
    begin
      SearchLinkedList := position;
      Exit;
    end;
    current := current^.next;
    position := position + 1;
  end;
  
  SearchLinkedList := -1; { Not found }
end;

{ Free all nodes (cleanup) }
procedure FreeLinkedList(var list: TLinkedList);
var
  current, temp: PNode;
begin
  current := list.head;
  while current <> nil do
  begin
    temp := current;
    current := current^.next;
    Dispose(temp);
  end;
  list.head := nil;
  list.size := 0;
end;

{ Main program with example usage of values 10, 20, 30 }
var
  myList: TLinkedList;
  searchResult: Integer;
begin
  WriteLn('=== LINKED LIST DEMONSTRATION WITH VALUES 10, 20, 30 ===');
  WriteLn;
  
  { Initialize the list }
  InitLinkedList(myList);
  WriteLn('Initialized an empty linked list');
  TraverseLinkedList(myList);
  WriteLn;
  
  { Insert 10 at the beginning }
  WriteLn('1. Inserting 10 at beginning...');
  InsertAtBeginningLinkedList(myList, 10);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Insert 20 at the end }
  WriteLn('2. Inserting 20 at end...');
  InsertAtEndLinkedList(myList, 20);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Insert 30 at position 2 }
  WriteLn('3. Inserting 30 at position 2...');
  InsertAtPositionLinkedList(myList, 30, 2);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Search for values }
  WriteLn('4. Searching for values:');
  searchResult := SearchLinkedList(myList, 10);
  if searchResult <> -1 then
    WriteLn('   Value 10 found at position ', searchResult)
  else
    WriteLn('   Value 10 not found');
    
  searchResult := SearchLinkedList(myList, 20);
  if searchResult <> -1 then
    WriteLn('   Value 20 found at position ', searchResult)
  else
    WriteLn('   Value 20 not found');
    
  searchResult := SearchLinkedList(myList, 30);
  if searchResult <> -1 then
    WriteLn('   Value 30 found at position ', searchResult)
  else
    WriteLn('   Value 30 not found');
    
  searchResult := SearchLinkedList(myList, 40);
  if searchResult <> -1 then
    WriteLn('   Value 40 found at position ', searchResult)
  else
    WriteLn('   Value 40 not found');
  WriteLn;
  
  { Delete from beginning }
  WriteLn('5. Deleting from beginning...');
  DeleteFromBeginningLinkedList(myList);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Delete from end }
  WriteLn('6. Deleting from end...');
  DeleteFromEndLinkedList(myList);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Insert values again for more operations }
  WriteLn('7. Re-inserting values 10, 20, 30...');
  InsertAtBeginningLinkedList(myList, 10);
  InsertAtEndLinkedList(myList, 20);
  InsertAtEndLinkedList(myList, 30);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Delete from position 2 (which should be 20) }
  WriteLn('8. Deleting from position 2...');
  DeleteFromPositionLinkedList(myList, 2);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Check if list is empty }
  WriteLn('9. Checking if list is empty...');
  if IsLinkedListEmpty(myList) then
    WriteLn('   List is empty')
  else
    WriteLn('   List is not empty');
  WriteLn;
  
  { Clear the list completely }
  WriteLn('10. Deleting remaining elements...');
  while not IsLinkedListEmpty(myList) do
    DeleteFromBeginningLinkedList(myList);
  TraverseLinkedList(myList);
  WriteLn;
  
  { Final check if empty }
  WriteLn('11. Final check if list is empty...');
  if IsLinkedListEmpty(myList) then
    WriteLn('   List is empty')
  else
    WriteLn('   List is not empty');
  WriteLn;
  
  { Cleanup memory }
  FreeLinkedList(myList);
  WriteLn('Memory cleaned up. Program complete.');
end.