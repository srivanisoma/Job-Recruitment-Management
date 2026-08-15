trigger AccountTrigger on Account (before insert,before update,before delete,after insert,after update,after delete,after undelete) {
string a='Hello World' ;
    system.debug(a);
    if ((trigger.isinsert || trigger.isupdate) && trigger.isbefore)
    trigger.new[0].Audit_Notes__c=a;
}