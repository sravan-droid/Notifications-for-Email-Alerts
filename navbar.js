class NavbarBuilder {
    constructor(config) {        
        this.config = config;        
        this.container = document.getElementById(config.containerId);        
        
        if (!this.container) {
            console.error(`Navbar container with ID '${config.containerId}' not found.`);
            return;
        }
        this.container.innerHTML = ''; 
    }


    _buildBrand() {
        const brand = this.config.brand;
        if (!brand) return '';

        let searchHtml = '';
        if (this.config.search && this.config.search.enabled) {
            searchHtml = this._buildSearch();
        }

        return `            
            <a href="${brand.href}">
                <img src="${brand.logo}" class ="brand-logo" />
            </a>                            
            ${searchHtml}
        `;
    }


    _buildSearch() {
        const search = this.config.search;
        if (!search || !search.enabled) return '';

        return `
            <td width="34%" style="text-align:center;height: 100%;">
                <form action="${search.action}" name="globalsearchForm" id="globalsearchForm" style="display:inline-flex;width:100%;">
                    <div class="form-inline globalsearchForm">
                        <div class="input-group-prepend" style="display:inline;">
                            <button class="search-btn btn-secondary1 sps-search" type="submit"></button>
                        </div>
                        <input class="form-control globalsearchInput"  type="text" placeholder="Search" aria-label="Search" name="query" id="Searchtypeahead">
                    </div>
                </form>
            </td>
        `;
    }


    _buildGlobalSearch() {
        const search = this.config.search;
        if (!search || search.enabled) return '';

        return `
            <li class="nav-item">
                <a class="actions-menu-btn" href="GlobalSearchbyModule.aspx">
                    <i class="sps-search"></i>
                </a>
            </li>
        `;        
    }    


    _generateMenuSection() {
        const menuItems = this.config.menuItems || [];
                                                        
        return `     
            <div  class='menu-bar-container noprint'>
                <ul id='navmenu-h'>                 
                    ${menuItems.map(item => 
                        item.favMenu ? this.generateFavMenu(item) : this.generateMenuItem(item)
                    ).join("")}
                </ul>
            </div>                    
        `;
    }



    generateFavMenu(item) {
        if (!item || !item.favMenu) return "";

        const subMenuContent = item.submenu.map(subMenuItem =>
            this.generateFavMenuItem(subMenuItem)
        ).join("");

        
        const mainIcon = item.iconHtml ? item.iconHtml : ``;

        return `
            <li>
                <a href='#' class='fav-menu'>${mainIcon}</a>
                <ul class='sub_menu'>
                    ${subMenuContent}
                </ul>
            </li>
        `;
    }



    generateFavMenuItem(item) {
        if (!item) return "";

        let linkAttributes = '';
        let onClickAttribute = '';
        let idAttribute = '';
        let roleAttribute = '';
        let dataAttributes = '';
        let linkStyleAttribute = '';
        let linkClassAttribute = '';
        let listItemStyle = 'width:250px;';
        let listItemClass = '';
        let linkID = '';

        if (item.submenu && item.submenu.length > 0 && item.isCategory) {
            const categoryId = item.id || '';
            const dataId = item.data_id || '';

            if (item.linkStyle) {
                linkStyleAttribute = `style='${item.linkStyle}'`;
            }

            listItemClass = 'FavCategory';
            idAttribute = `id='${categoryId}'`;
            dataAttributes = `data-id='${dataId}'`;

            return `
                <li style='${listItemStyle}' class='${listItemClass}' ${idAttribute} ${dataAttributes}>
                    <a href='#' ${linkStyleAttribute}>${item.text}<span style='float:right;'><i class="sps-chevron-right"></i></span></a>
                    <ul class='nestedmenu' style='width:250px;'>
                        ${item.submenu.map(subMenuItem =>
                            this.generateFavMenuItem(subMenuItem)
                        ).join("")}
                    </ul>
                </li>
            `;
        } else {
            if (item.href) {
                linkAttributes += `href="${item.href}"`;
            } else if (item.onClick) {
                onClickAttribute = `onClick="${item.onClick}"`;
                linkAttributes += `href="#"`;
            } else {
                linkAttributes = `href="#"`;
            }

            if (item.target) {
                linkAttributes += ` target="${item.target}"`;
            }
            if (item.title) {
                linkAttributes += ` title="${item.title}"`;
            }

            if (item.id) {
                idAttribute = `id="${item.id}"`;
            }
            if (item.role) {
                roleAttribute = `role="${item.role}"`;
            }
            if (item['data-toggle']) {
                dataAttributes += `data-toggle="${item['data-toggle']}"`;
            }
            if (item['data-width']) {
                dataAttributes += ` data-width="${item['data-width']}"`;
            }

            let combinedLinkStyle = '';
            if (item.style) {
                combinedLinkStyle += item.style;
            }
            if (item.linkStyle) {
                if (combinedLinkStyle) {
                    combinedLinkStyle += ';';
                }
                combinedLinkStyle += item.linkStyle;
            }
            if (combinedLinkStyle) {
                linkStyleAttribute = `style='${combinedLinkStyle}'`;
            }

            if (item.class) {
                linkClassAttribute = `class='${item.class}'`;
            }

            const shortcut = item.shortcut ?
                `&nbsp; <span class='shortcuts'>Alt + <span style='font-size:15px;'>${item.shortcut}</span></span>` : '';

            return `
                <li style='${listItemStyle}'>
                    <a ${linkAttributes} ${onClickAttribute} ${idAttribute} ${roleAttribute} ${dataAttributes} ${linkStyleAttribute} ${linkClassAttribute}>
                        ${item.text}${shortcut}
                    </a>
                </li>
            `;
        }
    }



    
    generateMenuItem(item) {
        if (!item) return ""
    
        if (item.submenu && item.submenu.length > 0) {
            return `
                <li>
                    <a href="#">
                        ${item.text || ""}    
                    </a>
                    <ul class='sub_menu'>
                        ${item.submenu.map((subItem) => this.generateSubmenuItem(subItem)).join("")} 
                    </ul>                                           
                </li>
            `
        } else {
            return this.generateSubmenuItem(item);            
        }
    }



    generateSubmenuItem(item) {                
        return `
                <li><a href= "${item.href || "#"}">${item.text || ""}</a></li>
            `                
    }



    _buildUserDropdown() {
        const user = this.config.user;        
        const displayName = user.displayName || 'User';

        return `
            <li class="nav-item dropdown" data-dropdown='#dropdown-Login'>
                <a class="actions-menu-btn dropdown-toggle" href="#">
                    <i class='sps-user-circle-o mr-1'></i> ${displayName}
                </a>
            </li>
        `;
    }


    _buildLegacySystemLink() {
        const legacySystem = this.config?.legacy;

        if (!legacySystem) return '';

        return `
            <li class="nav-item">
                <a class="actions-menu-btn" target='new' href='${legacySystem.href}'>                    
                    <img src='image/Top/LegacyLogin.png' width='20px' height='22px' align='middle' title='Legacy System'/>
                </a>
            </li>
        `;
    }




    _buildCart() {
        const cart = this.config.cart;
        if (!cart) return '';
        return `
            <li class="nav-item">
                <a class="actions-menu-btn"  href="${cart.href}"><i class="sps-incart"></i>Cart: <span ID="navCartCount">${cart.count}</span></a>
            </li>
        `;
    }


    _buildNotifications() {
        const notifications = this.config.notifications;
        if (!notifications) return '';
        return `
            <li class="nav-item">
                <a class="actions-menu-btn"  href="${notifications.href}">
                    <div class="notifications">
                        <span id="navCRMCount" >${notifications.count}</span>
                        <i class="sps-envelope-open-o"></i>
                    </div>
                </a>
            </li>
        `;
    }




    _buildAlerts() {
        const updateAlert = this.config.updateAlert;
        if (!updateAlert || !updateAlert.enabled) return '';
        let alertsHtml = '';        
        return `
                <li class="nav-item">
                    <a class="actions-menu-btn" href="${updateAlert.href}" title='${updateAlert.title}' target='new' >
                        <div class="updateAlert" > 
                            <i class="sps-bell-1"></i>
                            <span>Update Alert</span>
                        </div> 
                    </a>
                </li>
            `;                
    }


    _buildAlertMsg() {
        const alertMessage = this.config?.alerts?.message || '';
        if (!alertMessage) return '';

        return `
            <tr>
                <td class="custom-alert-message" >
                    ${alertMessage}
                </td>
            </tr>
        `;
    }



    _buildCustomMsg() {
        const customMsg = this.config?.customMessage;

        if (!customMsg?.enabled) return ''; 

        const paymentType = customMsg?.paymentType || '';
        const message = customMsg?.message || '';
        const backgroundColor = customMsg?.backgroundColor || '';
        const hasAccountingLink = customMsg?.hasAccountingLink || false;
        const sendMessageUrl = customMsg?.sendMessageUrl || '';
        const creditCardUrl = customMsg?.creditCardUrl || '';
        const viewStatementUrl = customMsg?.viewStatementUrl || '';

        let linksHtml = '';        

        if (paymentType === 'CreditCard' || paymentType === 'CCandBal') {
            // Send Message button
            linksHtml += `<div style='float:left;padding:4px;'>
                                <a href="${sendMessageUrl}" role="button" data-toggle="modal" style="display:inline;background-color: #424242;color:white;padding: 6px;border-radius: 4px;font-size: 12px;">Send Message to SPS</a>
                            </div>`;
                            
            linksHtml += `<div style='float:left;'>&nbsp;&nbsp;&nbsp;&nbsp;</div>`;
            
            if (paymentType === 'CCandBal') {
                const viewStatementText = hasAccountingLink ? 'View Statement' : '';
                linksHtml += `<div style='float:left;padding:4px;'>`;

                linksHtml += `<a href='javascript:void(0);' role="button" data-toggle="modal" NAME='My Window Name' title=' Click here for details ' onClick="window.open('${creditCardUrl}','Ratting','directories=no,titlebar=no,toolbar=no,location=no,status=no,menubar=no,width=880,height=865,0,status=0,')" data-toggle="modal" width="480" style='color:blue;text-decoration:underline;'>Submit Credit Card Information</a>`;

                linksHtml += `&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href='javascript:void(0);' NAME='My Window Name' title=' Click here for details ' onClick="window.open('${viewStatementUrl}','Ratting','directories=no,titlebar=no,toolbar=no,location=no,status=no,menubar=no,width=880,height=900,0,status=0,')" data-toggle="modal" width="480" style='color:blue;text-decoration:underline;'>${viewStatementText}</a>`;
                linksHtml += `</div>`;

            } else {
                linksHtml += `<div  style='float:left;padding:4px;'>
                                    <a href='javascript:void(0);' role="button" data-toggle="modal" NAME='My Window Name' title=' Click here for details ' onClick="window.open('${creditCardUrl}','Ratting','directories=no,titlebar=no,toolbar=no,location=no,status=no,menubar=no,width=880,height=865,0,status=0,')" data-toggle="modal" width="480" style='color:blue;text-decoration:underline;'>Submit Credit Card Information</a>
                            </div>`;
            }

        } else {
            // Send Message button
            linksHtml += `<div  style='float:left;padding:4px;'>
                                <a href="${sendMessageUrl}" role="button" data-toggle="modal" style='display:inline;background-color: #424242;color:white;padding: 6px;border-radius: 4px;font-size: 12px;'>
                                    Send Message to SPS
                                </a>
                            </div>`;
            

            // View Statement link 
            const viewStatementText = hasAccountingLink ? 'View Statement' : '';
            linksHtml += `<div style='float:right;padding:4px;'>
                                <a href='javascript:void(0);' NAME='My Window Name' title=' Click here for details ' onClick="window.open('${viewStatementUrl}','Ratting','directories=no,titlebar=no,toolbar=no,location=no,status=no,menubar=no,width=880,height=900,0,status=0,')" data-toggle="modal" width="480" style='color:blue;text-decoration:underline;font-size: 12px;'>
                                    ${viewStatementText}
                                </a>
                            </div>`;
        }

        return `
            <tr class='trPaymentAlert'>
                <td style="border-bottom:1px solid #ddd">
                    <table class="" width='100%'>
                        <tr>
                            <td style="color:#2f2f2f;width:65%;background-color:${backgroundColor};font-size: 12px;padding: 4px;">
                                ${message}
                            </td>
                            <td style="background-color:${backgroundColor};">
                                ${linksHtml}
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        `;
    }
    

    _generateDropDownLogin(userMenuItems) {
        const dropdownLogin = document.createElement('div');
        dropdownLogin.id = 'dropdown-Login';
        dropdownLogin.className = 'dropdown-Login dropdown-menu has-tip anchor-right';
        dropdownLogin.style.borderRadius = '0px';

        if (userMenuItems && userMenuItems.length > 0) {
            let htmlContent = '';
            userMenuItems.forEach(item => {
                let linkAttributes = '';
                let onClickAttribute = '';
                let idAttribute = '';
                let roleAttribute = '';
                let dataAttributes = '';
                let linkStyleAttribute = '';
                let className = 'dropdown-item'; 
                
                if (item.href) {
                    linkAttributes += `href="${item.href}"`;
                }

                if (item.onClick) {
                    onClickAttribute = `onClick="${item.onClick}"`;
                }
                            
                if (item.target) {
                    linkAttributes += ` target="${item.target}"`;
                }

                if (item.id) {
                    idAttribute = `id="${item.id}"`;
                }
                
                if (item.role) {
                    roleAttribute = `role="${item.role}"`;
                }

                if (item['data-toggle']) {
                    dataAttributes += `data-toggle="${item['data-toggle']}"`;
                }
                if (item['data-width']) {
                    dataAttributes += ` data-width="${item['data-width']}"`;
                }
                
                if (item.linkStyle) {
                    linkStyleAttribute = `style="${item.linkStyle}"`;
                }

                if (item.className) {
                    className += ` ${item.className}`;
                }

                htmlContent += `
                    <li>
                        <a class="${className}" ${linkAttributes} ${onClickAttribute} ${idAttribute} ${roleAttribute} ${dataAttributes} ${linkStyleAttribute}>
                            ${item.iconClass ? `<span class='${item.iconClass}' ${item.style ? `style='${item.style}'` : ''}></span>` : ''}
                            <span style='padding-left:10px;'>${item.text}</span>
                        </a>
                    </li>
                `;

                // Add divider if specified for this item
                if (item.hasDivider) {
                    htmlContent += `<div class="dropdown-divider"></div>`;
                }
            });

            dropdownLogin.innerHTML = htmlContent;
            this.container.parentNode.appendChild(dropdownLogin);
        }
    }


    updateNavbarHeightVar() {
        const headerEl = document.getElementById('Header');
        if (!headerEl) return;

        const currentHeight = headerEl.offsetHeight + 'px';
        const rootStyles = getComputedStyle(document.documentElement);
        const currentVarValue = rootStyles.getPropertyValue('--navbar-height').trim();

        if (currentHeight !== currentVarValue) {
            document.documentElement.style.setProperty('--navbar-height', currentHeight);    
            console.log(`--navbar-height updated to ${currentHeight}`);        
        }
    }


    /*async function updateCart(count) {
        const cartEl = document.getElementById('navCartCount');
        if (!cartEl) return;

        if (count == null) {
            try {
                const response = await fetch(`vCart.aspx?act=getCartCount`);
                if (!response.ok) {
                    console.error('Failed to fetch cart count:', response.statusText);
                    return;
                }
                const data = await response.json();
                count = data?.cartCount;
            } catch (error) {
                console.error('Error while fetching cart count:', error);
                return;
            }
        }

        cartEl.textContent = count;
    }*/


    updateCRM(count) {
        const CRMEl = document.getElementById('navCRMCount');
        if (!CRMEl) return;
        CRMEl.textContent = count;
    }


    render() {
        const { fullWidth, menuItems, userMenuItems } = this.config;
        const widthClass = fullWidth ? 'full-width' : 'fixed-width';

        let navbarHtml = `            
            <td>
                <div id='Header' class='fixed-wrapper'>
                    <div class='fixed-top ${widthClass}'>
                        <table border='0' width='100%' >
                            <tr>
                                <td class="sps-navbar">
                                    <table width='100%'>
                                        <tr>
                                            <td width="33%" style="text-align:left;">
                                                ${this._buildBrand()}
                                            </td>                                            
                                            <td width="33%" style="text-align:right;height: 100%;">
                                                <div class="actions-menu">
                                                    <ul class="navbar-nav actions-nav" >
                                                        ${this._buildAlerts()}
                                                        ${this._buildNotifications()}
                                                        ${this._buildGlobalSearch()}
                                                        ${this._buildCart()}
                                                        ${this._buildUserDropdown()}
                                                        ${this._buildLegacySystemLink()}
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            ${this._buildAlertMsg()}
                            ${this._buildCustomMsg()}
                            <tr>
                                <td class='menu-bar'>
                                    ${this._generateMenuSection()}
                                </td>
                            </tr>                            
                        </table>
                    </div>
                </div>
            </td>
        `;

        this.container.innerHTML = navbarHtml;
        
        this._generateDropDownLogin(userMenuItems);

        requestAnimationFrame(() => {
            this.updateNavbarHeightVar();
        });        
    }
}




document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".links li code").forEach(function (el) {
        el.style.display = "none";
    });

    document.querySelectorAll(".links li p").forEach(function (p) {
        p.addEventListener("click", function () {
            const next = p.nextElementSibling;
            if (next && next.tagName.toLowerCase() === "code") {
                if (
                    next.style.display === "none" ||
                    next.style.display === ""
                ) {
                    next.style.display = "block";
                } else {
                    next.style.display = "none";
                }
            }
        });
    });

    
    function addHoverEffect(selector) {
        document.querySelectorAll(selector).forEach(function (el) {
            el.addEventListener("mouseenter", function () {
                el.classList.add("iehover");
            });
            el.addEventListener("mouseleave", function () {
                el.classList.remove("iehover");
            });
        });
    }
    
    addHoverEffect("#navmenu-h li");
    addHoverEffect("#navmenu-v li");
    addHoverEffect("#navmenu-d li");
    addHoverEffect("#navmenu-h li ul.nestedmenu li");
    addHoverEffect("#navmenu-v li ul.nestedmenu li");
    addHoverEffect("#navmenu-d li ul.nestedmenu li");
});

function getDaysUntilExpiry(expirationDateStr) {
    const today = new Date();
    const expirationDate = new Date(expirationDateStr);
    const timeDiff = expirationDate - today;
    const daysLeft = Math.ceil(timeDiff / (1000 * 60 * 60 * 24));
    return daysLeft;
}

window.notifications = [];
emailSettings.forEach(setting => {
    if(setting.EmailProvider == "office365"){
        const daysLeft = getDaysUntilExpiry(JSON.parse(setting.APIInfo).ClientSecretExpiration);

        let iconClass = "";
        let status = "";
        let bgColorClass = "";

        if (daysLeft <= 0) {
            iconClass = "sps-alert-triangle expired";
            status = "Expired";
            bgColorClass = "bg-danger"
        } else if (daysLeft <= 7) {
            iconClass = "sps-alert-triangle expiring";
            status = "Expiring Soon";
            bgColorClass = "bg-warning"
        }

        if (iconClass) {
            window.notifications.push({
            icon: iconClass,
            bgColor: bgColorClass,
            title: `${setting.SMTPUserName} Secret ${status}`,
            message: `<span>Client secret ${status === "Expired" ? "has expired. Renew it to send emails." : `expires in ${daysLeft} day${daysLeft !== 1 ? "s" : ""}. Renew it to keep sending emails.`}`,
            link: `EmailSetup.aspx?Section=DomainHealth&DomainID=${setting.ID}&DomainName=${setting.SMTPUserName}&renew=1`
            });
        }
    }
});


document.addEventListener("DOMContentLoaded", function () {
  const container = document.getElementById("notification-container");
  const bell = document.getElementById("notification-bell");
  const panel = document.getElementById("notification-panel");
  const list = document.getElementById("notification-list");
  const count = document.getElementById("notification-count");
  const closeBtn = document.getElementById("close-panel");

  const notifications = window.notifications || [];
  if (notifications.length === 0) return;

  container.style.display = "block";

  // ---------- Pulse control ----------
  const PULSE_SEEN_KEY = "notificationPulseSeen";
  const LAST_COUNT_KEY = "notificationLastCount";

  const lastCount = parseInt(localStorage.getItem(LAST_COUNT_KEY) || "0", 10);
  const hasNew = notifications.length > lastCount;

  if (hasNew) localStorage.setItem(PULSE_SEEN_KEY, "false");
  localStorage.setItem(LAST_COUNT_KEY, String(notifications.length));

  const pulseSeen = localStorage.getItem(PULSE_SEEN_KEY) === "true";
  if (!pulseSeen) bell.classList.add("pulse");
  // ----------------------------------

  // helpers for circle styles
  function getIconCircleHTML(iconClass) {
    const isExpired = (iconClass || "").includes("expired");
    const isExpiring = (iconClass || "").includes("expiring");

    if (isExpired) {
      return `<div style="background-color:#f2dede;border-color:#eed3d7;border-radius:100%;width:25px;height:25px;padding:7px;margin-right:10px;">
                <i class="${iconClass}"></i>
              </div>`;
    }

    if (isExpiring) {
      return `<div style="border-radius:100%;width:25px;height:25px;padding:7px;margin-right:10px;color:#664d03;background-color:#fff3cd;border-color:#ffecb5;">
                <i class="${iconClass}"></i>
              </div>`;
    }

    // default circle (optional)
    return `<div style="border-radius:100%;width:25px;height:25px;padding:7px;margin-right:10px;background:#e9ecef;">
              <i class="${iconClass}"></i>
            </div>`;
  }

  // Render notifications
  list.innerHTML = "";
  notifications.forEach((n) => {
    const li = document.createElement("li");
    li.style.display = "flex";
    li.style.cursor = "pointer";

    // circle icon (your requested structure)
    const iconWrap = document.createElement("div");
    iconWrap.innerHTML = getIconCircleHTML(n.icon);

    // content
    const content = document.createElement("div");
    content.innerHTML = `<div style="font-size:16px;padding-bottom:5px;">${n.title}</div>
                         <span class="content">${n.message}</span>`;

    li.appendChild(iconWrap.firstElementChild); // append the circle div
    li.appendChild(content);

    li.addEventListener("click", () => {
      window.location.href = n.link;
    });

    list.appendChild(li);
  });

  count.textContent = notifications.length;
  count.style.display = notifications.length > 0 ? "block" : "none";

  // Panel open/close persistence
  const isPanelOpen = localStorage.getItem("notificationPanelOpen") === "true";
  if (isPanelOpen || localStorage.getItem("notificationPanelOpen") === null) {
    panel.classList.add("active");
  }

  // Toggle panel
  bell.addEventListener("click", function () {
    localStorage.setItem(PULSE_SEEN_KEY, "true");
    bell.classList.remove("pulse");

    panel.classList.toggle("active");
    const nowOpen = panel.classList.contains("active");
    localStorage.setItem("notificationPanelOpen", nowOpen);
  });

  closeBtn.addEventListener("click", function () {
    panel.classList.remove("active");
    localStorage.setItem("notificationPanelOpen", "false");
  });

  document.addEventListener("click", function (e) {
    if (!bell.contains(e.target) && !panel.contains(e.target)) {
      if (panel.classList.contains("active")) {
        panel.classList.remove("active");
        localStorage.setItem("notificationPanelOpen", "false");
      }
    }
  });
});




