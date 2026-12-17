from collections import deque
if __name__=="__main__":
    q = deque()
#enqueue
    q.append(10)
    q.append(20)
    q.append(30)
    print(q)
    q.append('one')
    print(q)
#dequeue
    q.popleft()
    print(q)
    q.popleft()
    print(q)
#getfront
    print(q[0])
#getrear
    print("the last element:",q[-1])
#is empty()
    if not q:
        print("queue is empty")
    else:
        print("queue is not empty")


#get size queue
        print(len(q))
