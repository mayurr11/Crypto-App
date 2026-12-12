function store = kmsLog(store, action)
% Add a time-stamped line to the audit log.
    store.log{end+1} = [datestr(now, 31) ' | ' action];
end
