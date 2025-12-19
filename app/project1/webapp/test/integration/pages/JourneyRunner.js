sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/employee_detailList",
	"project1/test/integration/pages/employee_detailObjectPage",
	"project1/test/integration/pages/employee_projectsObjectPage"
], function (JourneyRunner, employee_detailList, employee_detailObjectPage, employee_projectsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheemployee_detailList: employee_detailList,
			onTheemployee_detailObjectPage: employee_detailObjectPage,
			onTheemployee_projectsObjectPage: employee_projectsObjectPage
        },
        async: true
    });

    return runner;
});

