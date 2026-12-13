Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172940;
	b=CxrLVYNcZIj6wRu6lyZ34MzpkVtcJSbsZlGq7IaIzZqIc18oo9dqdlGFSm4ogqjSyjxk
	 Rl6up5jSGkUZgLadTPvhjtcK2SXOLQCaD6SpnSW9wM4YOxvKSmpptpqq58zGDl+vbWNgk
	 XG7TttYyV/obEbpzIesru/npPk9+JZAVgGCrARVCYr6IZZK4qicTuwsvZnRkKfaQ4TExo
	 9zKRroq2Wc5GmLX24YF3MU8lFhYjvVJhWajMno7hv1IWnYJ7lOFYHJe1rTl61jI4bQRcL
	 QGUB/NZgBqnTKNYPOBlCe41wHlN73tl0bUrUGgHPGsc1bRs0USQ7oDEMc9UvuJ4zA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=pPERIjOe3LcIqJ/NlIEqAn89G1eYonmOJTdYmGY92jM=;
	b=aWivlpmNPyKrtgrfuQLeV7MhcOwHkpYht85eJ251cuq/IkRYyt9q3njKC4u+xiYWvb9Y
	 Hw8l9r0Os01GxgxNbpWVuxWr6SZvZPCSSaM7bSwo+QHQA6NhEsZS/w/RPeO2Q6QDuCvq1
	 Ybb7GG096EvVTa+W6C2D80e1tlbGBMtYJU4EOJVnVDmgZZj6WdzA398URT/8b2m4Z4U5I
	 ceCyBXVFfXOrM5bz2FX2JXLQhowmp05sFEHk99ClG6xjtjQmLrPq29Jz3Xv0d80bwurNT
	 ZTsOWPdRSciWVtUG/5XQzKR13WXl1hhLhMW1r33CDQCjOmz033vQa9Af4JPdf5Xwhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVEo7T7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D391A606A31D
	for <syzbot@lists.linux.dev>; Sun, 13 Dec 2026 14:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVEo7T7y
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 57E431F01562;
	Sun, 13 Dec 2026 14:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797172940;
	bh=pPERIjOe3LcIqJ/NlIEqAn89G1eYonmOJTdYmGY92jM=;
	h=From:To:Cc:Subject:Date;
	b=iVEo7T7y02bda68R1NF1hykd9egkDyANM+BQ/wf38fsyZ3YxR9ZjLOKfQYQpIFXWI
	 zMI1mlxvfDrFw0xorkRZ0BMrfTk8MVu96ml5XwUweGX/bOjqmZaLGrSYOentSwcj8I
	 AmDD4rttfHY65yUsy6foZWMNDp3Wp3ceCiVXT8Nr7ci++cFrEeNxpcyGR+NqAcbAzY
	 ++a5aNRkHp+4CTPbmFGC4K2NDBO1kcWUI4NhFJJSTuk4CO/uJe1lhapTyErWe7HGmr
	 VAs//ebHAaU2LlamAoNxug2FZUdptPAWMRLNl5C5jErVqSq/No5zEKINZUoFownNUC
	 iydqx1XWzhzXg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] usb: gadget: deep-copy strings and synchronize configfs accesses
Message-ID: <5064febc-0d82-4138-aea9-0c59daf374d6@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Sun, 13 Dec 2026 14:42:20 +0000 (UTC)

When binding a configfs USB gadget in configfs_composite_bind(),
usb_gstrings_attach() calls copy_gadget_strings() to attach device and
configuration strings to cdev->gstrings. Previously, copy_gadget_strings()
only shallow-copied the usb_string.s pointers, leaving cdev->gstrings
pointing directly to buffers managed by configfs (such as gs->manufacturer
or cn->configuration). If userspace removed a configfs strings directory
while the gadget remained bound, gadget_language_attr_release() or
gadget_config_name_attr_release() freed those buffers while cdev->gstrings
still referenced them. Subsequent string descriptor requests in
composite_setup() -> get_string() -> usb_gadget_get_string() then called
strlen() on the freed pointer, triggering a slab-use-after-free. In
addition, configfs string attribute accesses and list modifications were
not serialized with gi->lock against configfs_composite_bind(), list_del()
ran in .release callbacks without gi->lock, gadget_language_string_drop()
omitted config_item_put() and leaked struct gadget_string, and
configfs_composite_bind() left stale string IDs and cdev->usb_strings set
when rebinding with empty string lists.

Update copy_gadget_strings() to allocate storage for and deep-copy all
non-empty usb_string.s strings into the usb_gadget_string_container buffer,
and clear cdev->usb_strings in composite_dev_cleanup(). Guard configfs
string attribute reads/writes and language/string creation and removal with
gi->lock, move list_del() from the .release callbacks into .drop_item under
gi->lock, and add the missing config_item_put() in
gadget_language_string_drop(). Also reset iManufacturer, iProduct,
iSerialNumber, cdev.usb_strings, and c->iConfiguration in
configfs_composite_bind() when the corresponding string lists are empty.

Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+1eb2c54aba66afae2cc1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1eb2c54aba66afae2cc1
Link: https://syzkaller.appspot.com/ai_job?id=db6ced26-f627-4a3f-8aba-8b357ab804f4
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
To: <linux-usb@vger.kernel.org>
To: "Neill Kapron" <nkapron@google.com>
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>

---
diff --git a/drivers/usb/gadget/composite.c b/drivers/usb/gadget/composite.c
index de6776850..6dd80ae75 100644
--- a/drivers/usb/gadget/composite.c
+++ b/drivers/usb/gadget/composite.c
@@ -14,6 +14,7 @@
 #include <linux/device.h>
 #include <linux/utsname.h>
 #include <linux/bitfield.h>
+#include <linux/overflow.h>
 #include <linux/uuid.h>
 
 #include <linux/usb/composite.h>
@@ -1410,21 +1411,36 @@ static struct usb_gadget_string_container *copy_gadget_strings(
 	struct usb_gadget_strings **gs_array;
 	struct usb_gadget_strings *gs;
 	struct usb_string *s;
-	unsigned mem;
+	size_t struct_mem;
+	size_t str_mem = 0;
+	size_t str_rem;
 	unsigned n_gs;
 	unsigned n_s;
 	void *stash;
+	char *str_buf;
 
-	mem = sizeof(*uc);
-	mem += sizeof(void *) * (n_gstrings + 1);
-	mem += sizeof(struct usb_gadget_strings) * n_gstrings;
-	mem += sizeof(struct usb_string) * (n_strings + 1) * (n_gstrings);
-	uc = kmalloc(mem, GFP_KERNEL);
+	struct_mem = sizeof(*uc);
+	struct_mem += sizeof(void *) * (n_gstrings + 1);
+	struct_mem += sizeof(struct usb_gadget_strings) * n_gstrings;
+	struct_mem += sizeof(struct usb_string) * (n_strings + 1) * n_gstrings;
+
+	for (n_gs = 0; n_gs < n_gstrings; n_gs++) {
+		struct usb_string *org_s = sp[n_gs]->strings;
+
+		for (n_s = 0; n_s < n_strings; n_s++, org_s++) {
+			if (org_s->s && org_s->s[0])
+				str_mem += strlen(org_s->s) + 1;
+		}
+	}
+
+	uc = kmalloc(size_add(struct_mem, str_mem), GFP_KERNEL);
 	if (!uc)
 		return ERR_PTR(-ENOMEM);
 	gs_array = get_containers_gs(uc);
 	stash = uc->stash;
 	stash += sizeof(void *) * (n_gstrings + 1);
+	str_buf = (char *)uc + struct_mem;
+	str_rem = str_mem;
 	for (n_gs = 0; n_gs < n_gstrings; n_gs++) {
 		struct usb_string *org_s;
 
@@ -1438,10 +1454,16 @@ static struct usb_gadget_string_container *copy_gadget_strings(
 		for (n_s = 0; n_s < n_strings; n_s++) {
 			s = stash;
 			stash += sizeof(struct usb_string);
-			if (org_s->s)
-				s->s = org_s->s;
-			else
+			if (org_s->s && org_s->s[0] && str_rem) {
+				ssize_t copied = strscpy(str_buf, org_s->s, str_rem);
+				size_t len = (copied < 0 ? str_rem - 1 : copied) + 1;
+
+				s->s = str_buf;
+				str_buf += len;
+				str_rem -= len;
+			} else {
 				s->s = "";
+			}
 			org_s++;
 		}
 		s = stash;
@@ -1460,9 +1482,9 @@ static struct usb_gadget_string_container *copy_gadget_strings(
  * @sp: an array of usb_gadget_strings to attach.
  * @n_strings: number of entries in each usb_strings array (sp[]->strings)
  *
- * This function will create a deep copy of usb_gadget_strings and usb_string
- * and attach it to the cdev. The actual string (usb_string.s) will not be
- * copied but only a referenced will be made. The struct usb_gadget_strings
+ * This function will create a deep copy of usb_gadget_strings, usb_string,
+ * and the string character data (usb_string.s) and attach it to the cdev.
+ * The struct usb_gadget_strings
  * array may contain multiple languages and should be NULL terminated.
  * The ->language pointer of each struct usb_gadget_strings has to contain the
  * same amount of entries.
@@ -2510,6 +2532,7 @@ void composite_dev_cleanup(struct usb_composite_dev *cdev)
 		cdev->req = NULL;
 	}
 	cdev->next_string_id = 0;
+	cdev->usb_strings = NULL;
 	device_remove_file(&cdev->gadget->dev, &dev_attr_suspended);
 
 	/*
diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 568b2a0a6..17d38a915 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <linux/cleanup.h>
 #include <linux/configfs.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -390,6 +391,36 @@ static inline struct gadget_config_name *to_gadget_config_name(
 			 group);
 }
 
+static inline struct gadget_info *config_usb_cfg_to_gadget_info(
+		struct config_usb_cfg *cfg)
+{
+	return cfg_to_gadget_info(cfg);
+}
+
+static inline struct gadget_info *gadget_language_to_gadget_info(
+		struct gadget_language *gs)
+{
+	return container_of(to_config_group(gs->group.cg_item.ci_parent),
+			    struct gadget_info, strings_group);
+}
+
+static inline struct gadget_info *gadget_config_name_to_gadget_info(
+		struct gadget_config_name *cn)
+{
+	struct config_usb_cfg *cfg;
+
+	cfg = container_of(to_config_group(cn->group.cg_item.ci_parent),
+			   struct config_usb_cfg, strings_group);
+	return cfg_to_gadget_info(cfg);
+}
+
+static inline struct gadget_info *gadget_string_item_to_gadget_info(
+		struct config_item *item)
+{
+	return gadget_language_to_gadget_info(
+			to_gadget_language(item->ci_parent));
+}
+
 static inline struct usb_function_instance *to_usb_function_instance(
 		struct config_item *item)
 {
@@ -685,8 +716,6 @@ static void gadget_config_name_attr_release(struct config_item *item)
 	struct gadget_config_name *cn = to_gadget_config_name(item);
 
 	kfree(cn->configuration);
-
-	list_del(&cn->list);
 	kfree(cn);
 }
 
@@ -794,8 +823,6 @@ static void gadget_language_attr_release(struct config_item *item)
 	kfree(gs->manufacturer);
 	kfree(gs->product);
 	kfree(gs->serialnumber);
-
-	list_del(&gs->list);
 	kfree(gs);
 }
 
@@ -806,32 +833,34 @@ static const struct configfs_item_operations gadget_language_langid_item_ops = {
 static ssize_t gadget_string_id_show(struct config_item *item, char *page)
 {
 	struct gadget_string *string = to_gadget_string(item);
-	int ret;
+	struct gadget_info *gi = gadget_string_item_to_gadget_info(item);
 
-	ret = sprintf(page, "%u\n", string->usb_string.id);
-	return ret;
+	guard(mutex)(&gi->lock);
+	return sprintf(page, "%u\n", string->usb_string.id);
 }
 CONFIGFS_ATTR_RO(gadget_string_, id);
 
 static ssize_t gadget_string_s_show(struct config_item *item, char *page)
 {
 	struct gadget_string *string = to_gadget_string(item);
-	int ret;
+	struct gadget_info *gi = gadget_string_item_to_gadget_info(item);
 
-	ret = sysfs_emit(page, "%s\n", string->string);
-	return ret;
+	guard(mutex)(&gi->lock);
+	return sysfs_emit(page, "%s\n", string->string);
 }
 
 static ssize_t gadget_string_s_store(struct config_item *item, const char *page,
 				     size_t len)
 {
 	struct gadget_string *string = to_gadget_string(item);
+	struct gadget_info *gi = gadget_string_item_to_gadget_info(item);
 	int size = min(sizeof(string->string), len + 1);
 	ssize_t cpy_len;
 
 	if (len > USB_MAX_STRING_LEN)
 		return -EINVAL;
 
+	guard(mutex)(&gi->lock);
 	cpy_len = strscpy(string->string, page, size);
 	if (cpy_len > 0 && string->string[cpy_len - 1] == '\n')
 		string->string[cpy_len - 1] = 0;
@@ -867,19 +896,23 @@ static struct config_item *gadget_language_string_make(struct config_group *grou
 {
 	struct gadget_language *language;
 	struct gadget_string *string;
+	struct gadget_info *gi;
 
 	language = to_gadget_language(&group->cg_item);
+	gi = gadget_language_to_gadget_info(language);
 
 	string = kzalloc_obj(*string);
 	if (!string)
 		return ERR_PTR(-ENOMEM);
 
-	string->usb_string.id = language->nstrings++;
 	string->usb_string.s = string->string;
-	list_add_tail(&string->list, &language->gadget_strings);
-
 	config_item_init_type_name(&string->item, name, &gadget_string_type);
 
+	scoped_guard(mutex, &gi->lock) {
+		string->usb_string.id = language->nstrings++;
+		list_add_tail(&string->list, &language->gadget_strings);
+	}
+
 	return &string->item;
 }
 
@@ -888,17 +921,23 @@ static void gadget_language_string_drop(struct config_group *group,
 {
 	struct gadget_language *language;
 	struct gadget_string *string;
+	struct gadget_info *gi;
 	unsigned int i = USB_GADGET_FIRST_AVAIL_IDX;
 
 	language = to_gadget_language(&group->cg_item);
+	gi = gadget_language_to_gadget_info(language);
 	string = to_gadget_string(item);
 
-	list_del(&string->list);
-	language->nstrings--;
+	scoped_guard(mutex, &gi->lock) {
+		list_del(&string->list);
+		language->nstrings--;
 
-	/* Reset the ids for the language's strings to guarantee a continuous set */
-	list_for_each_entry(string, &language->gadget_strings, list)
-		string->usb_string.id = i++;
+		/* Reset the ids for the language's strings to guarantee a continuous set */
+		list_for_each_entry(string, &language->gadget_strings, list)
+			string->usb_string.id = i++;
+	}
+
+	config_item_put(item);
 }
 
 static const struct configfs_group_operations gadget_language_langid_group_ops = {
@@ -918,45 +957,47 @@ static struct config_group *gadget_language_make(struct config_group *group,
 {
 	struct gadget_info *gi;
 	struct gadget_language *gs;
-	struct gadget_language *new;
+	struct gadget_language *new __free(kfree) = kzalloc_obj(*new);
 	int langs = 0;
 	int ret;
 
-	new = kzalloc_obj(*new);
 	if (!new)
 		return ERR_PTR(-ENOMEM);
 
 	ret = check_user_usb_string(name, &new->stringtab_dev);
 	if (ret)
-		goto err;
-	config_group_init_type_name(&new->group, name,
-				    &gadget_language_type);
+		return ERR_PTR(ret);
 
 	gi = container_of(group, struct gadget_info, strings_group);
-	ret = -EEXIST;
+	guard(mutex)(&gi->lock);
 	list_for_each_entry(gs, &gi->string_list, list) {
 		if (gs->stringtab_dev.language == new->stringtab_dev.language)
-			goto err;
+			return ERR_PTR(-EEXIST);
 		langs++;
 	}
-	ret = -EOVERFLOW;
 	if (langs >= MAX_USB_STRING_LANGS)
-		goto err;
+		return ERR_PTR(-EOVERFLOW);
 
-	list_add_tail(&new->list, &gi->string_list);
+	config_group_init_type_name(&new->group, name,
+				    &gadget_language_type);
 	INIT_LIST_HEAD(&new->gadget_strings);
 
 	/* We have the default manufacturer, product and serialnumber strings */
 	new->nstrings = 3;
-	return &new->group;
-err:
-	kfree(new);
-	return ERR_PTR(ret);
+	list_add_tail(&new->list, &gi->string_list);
+	return &no_free_ptr(new)->group;
 }
 
 static void gadget_language_drop(struct config_group *group,
 				 struct config_item *item)
 {
+	struct gadget_info *gi = container_of(group, struct gadget_info,
+					      strings_group);
+	struct gadget_language *gs = to_gadget_language(item);
+
+	scoped_guard(mutex, &gi->lock)
+		list_del(&gs->list);
+
 	config_item_put(item);
 }
 
@@ -1737,6 +1778,11 @@ static int configfs_composite_bind(struct usb_gadget *gadget,
 		gi->cdev.desc.iSerialNumber = s[USB_GADGET_SERIAL_IDX].id;
 
 		gi->cdev.usb_strings = s;
+	} else {
+		gi->cdev.desc.iManufacturer = 0;
+		gi->cdev.desc.iProduct = 0;
+		gi->cdev.desc.iSerialNumber = 0;
+		gi->cdev.usb_strings = NULL;
 	}
 
 	if (gi->use_webusb) {
@@ -1796,6 +1842,8 @@ static int configfs_composite_bind(struct usb_gadget *gadget,
 				goto err_comp_cleanup;
 			}
 			c->iConfiguration = s[0].id;
+		} else {
+			c->iConfiguration = 0;
 		}
 
 		list_for_each_entry_safe(f, tmp, &cfg->func_list, list) {
diff --git a/include/linux/usb/gadget_configfs.h b/include/linux/usb/gadget_configfs.h
index 23c1091e8..bf4499c14 100644
--- a/include/linux/usb/gadget_configfs.h
+++ b/include/linux/usb/gadget_configfs.h
@@ -2,15 +2,20 @@
 #ifndef __GADGET_CONFIGFS__
 #define __GADGET_CONFIGFS__
 
+#include <linux/cleanup.h>
 #include <linux/configfs.h>
+#include <linux/mutex.h>
+#include <linux/slab.h>
 
 #define GS_STRINGS_W(__struct, __name)	\
 static ssize_t __struct##_##__name##_store(struct config_item *item, \
 		const char *page, size_t len)		\
 {							\
 	struct __struct *gs = to_##__struct(item);	\
+	struct gadget_info *gi = __struct##_to_gadget_info(gs); \
 	int ret;					\
 							\
+	guard(mutex)(&gi->lock);			\
 	ret = usb_string_copy(page, &gs->__name);	\
 	if (ret)					\
 		return ret;				\
@@ -21,6 +26,9 @@ static ssize_t __struct##_##__name##_store(struct config_item *item, \
 static ssize_t __struct##_##__name##_show(struct config_item *item, char *page) \
 {	\
 	struct __struct *gs = to_##__struct(item);	\
+	struct gadget_info *gi = __struct##_to_gadget_info(gs); \
+							\
+	guard(mutex)(&gi->lock);			\
 	return sprintf(page, "%s\n", gs->__name ?: "");	\
 }
 
@@ -45,44 +53,49 @@ static const struct config_item_type struct_in##_langid_type = {	\
 			struct config_group *group,			\
 			const char *name)				\
 	{								\
-	struct struct_member *gi;					\
+	struct struct_member *parent;					\
+	struct gadget_info *gi;						\
 	struct struct_in *gs;						\
-	struct struct_in *new;						\
+	struct struct_in *new __free(kfree) = kzalloc_obj(*new);	\
 	int langs = 0;							\
 	int ret;							\
 									\
-	new = kzalloc(sizeof(*new), GFP_KERNEL);			\
 	if (!new)							\
 		return ERR_PTR(-ENOMEM);				\
 									\
 	ret = check_user_usb_string(name, &new->stringtab_dev);		\
 	if (ret)							\
-		goto err;						\
-	config_group_init_type_name(&new->group, name,			\
-			&struct_in##_langid_type);			\
+		return ERR_PTR(ret);					\
 									\
-	gi = container_of(group, struct struct_member, strings_group);	\
-	ret = -EEXIST;							\
-	list_for_each_entry(gs, &gi->string_list, list) {		\
+	parent = container_of(group, struct struct_member, strings_group); \
+	gi = struct_member##_to_gadget_info(parent);			\
+	guard(mutex)(&gi->lock);					\
+	list_for_each_entry(gs, &parent->string_list, list) {		\
 		if (gs->stringtab_dev.language == new->stringtab_dev.language) \
-			goto err;					\
+			return ERR_PTR(-EEXIST);			\
 		langs++;						\
 	}								\
-	ret = -EOVERFLOW;						\
 	if (langs >= MAX_USB_STRING_LANGS)				\
-		goto err;						\
+		return ERR_PTR(-EOVERFLOW);				\
 									\
-	list_add_tail(&new->list, &gi->string_list);			\
-	return &new->group;						\
-err:									\
-	kfree(new);							\
-	return ERR_PTR(ret);						\
+	config_group_init_type_name(&new->group, name,			\
+			&struct_in##_langid_type);			\
+	list_add_tail(&new->list, &parent->string_list);		\
+	return &no_free_ptr(new)->group;				\
 }									\
 									\
 static void struct_in##_strings_drop(					\
 		struct config_group *group,				\
 		struct config_item *item)				\
 {									\
+	struct struct_member *parent = container_of(group,		\
+			struct struct_member, strings_group);		\
+	struct gadget_info *gi = struct_member##_to_gadget_info(parent); \
+	struct struct_in *gs = to_##struct_in(item);			\
+									\
+	scoped_guard(mutex, &gi->lock)					\
+		list_del(&gs->list);					\
+									\
 	config_item_put(item);						\
 }									\
 									\


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
