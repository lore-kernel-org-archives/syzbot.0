Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498032;
	b=zmzpQF6Oi/zPTYQgughJKZmrMexbyRt9FBDQNBAZmxM3Ah+TY16KoCLCJ2l+zXz4Oo2n
	 B88UDN6oOd8us9hkwI5YH4a6GvxEA+QPwfxrAqeNAS+uAeAH4oGMBV/JOK04d2wHQlY4E
	 SLuahUK5p+zY28IzTlzIuNj7Nxn/M/0ZfQJCfzXCdx1BtkKIGpUjtjGl3iXKQjHJxmp/N
	 EbUnCbjibzNJVxHCPHzIZdlQAcH8mTv7R7T8RCXx7ckmCColdrKMF/ll5aoQusJ22f3Yn
	 Ql2Ys0aZYLxnZwfqJz0wbw7lnt1l+2+36iLlqty5GegFpZcep1nX5k9VZSA0aPvdXJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=h8+5hLi3O0lhguebbolr0HyFZ4KnMh8d+rkRrog50to=;
	b=AggD1M11nGqZHd9l5C9dZYvChts7HNqOsm1MdKo+oyb7nR54AeFgDK+IjC6vy55TCQct
	 rgiVQeaoFbtJBem7q4EJddUoQbxlhttE4JH6lplEKLA4KlWeZwT7dcQ+rYJrNURo1UVSx
	 viU3rx+KiKDCe0Svt+gF63B1IlRlbSBLvx+9xSzU5WILr8GZba58MSEmWXMYlLmT2miPb
	 +aiZGKXIp4oSxElXHSs4zY+rDRnAiThck085xh0eZndD5hNezydkARvCnga4gw5d9S9sI
	 pBKfHP/YzbOAS4Hafb6rXF3cgexZP9mNtmv75kaHl6zjkz9MI29lUGIjwbqJcmPdHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M52byQuQ;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AC1606A31D
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 09:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M52byQuQ
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so238367e87.1
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 01:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498030; x=1798102830; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8+5hLi3O0lhguebbolr0HyFZ4KnMh8d+rkRrog50to=;
        b=M52byQuQxpoFrPW+I9i8KkzhvPVQQhPqDYlV6DsM1e3/xi+8Sf9ZPEGE17FfEfB56b
         4Ww/Yd2ffV9NZIdNtUklJHkW7c8EfUOdi+q/Dl6gbwHbq5OjeEkoNgKB/zioEO2ij5Uf
         R4JqbjF6cMIhJ3agJ9bAXKo0tUP7SxfBiz6D63isbHwEHdjbUl8qgWubvt1quW3GNk5c
         /knQU0JM0rJfDnpeFnR6skLAWiZRb9WTGLi3oYdmms6FNpc031LfXiTSk95WDUdZTJuL
         NN30blz1saJ84IIpp9R2jnnGINXEyM208AswjttrM7Fo+Kkt9O/Cn8+MbLte7Y9/vfLR
         1NIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498030; x=1798102830;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8+5hLi3O0lhguebbolr0HyFZ4KnMh8d+rkRrog50to=;
        b=aw+8V/dzFQfliakb5ewaba50Ji7gZdUMHKMLzIFw2unzP0em6ATsW0eDQk/LZUWeX9
         dAHH2iDT3tay9DwK2zNXfXNkWdDtEf91gWPQminNTrbMHM8u/T0hVr6kCERQ41Awu7kN
         j4iC/bSdZ04gUgPYJ02Bq54/H19TD0JUC7Z/pku8unXAwW+9DZ6AZkBBjUkBWcyxYsJ+
         sNXnNFW9l6gMgQkFQcGQFuEObG9zlQgtsEgz+iDxHiww8BQUNBjdB1eoxYtl1LS/qiNh
         XtX/KWQm5aavscrbr4EPmaSLmJJ7Jt5G9SeK0/bJJAWXkAuCri2S65s3JYW/Dc4WPnlg
         jabw==
X-Gm-Message-State: AB4q+uE8oMBGXDxzRrD7uCCHe/FPnEKcTX6J7ClLfQl3ozyrpajV2UEc
	1g23qPfD1ae734rCXX+dOcU/Jh6ILUDtAJGaQVrtF+3rGGILGOIM9gvHJJajE8h1y5w=
X-Gm-Gg: AZFdTZcPUTlxs5bg0ZIOzYje+gv1KXYKPAlzK3ubvBzY13tDI41tLGvjnNXWDK1Spv/
	hTgqVCu0YnoO3qA015uy+Io/VqHjfTnELTRFCPaf8M8kMzIz2YQ6D0vRq10oJchv2ZjklHOhLtD
	IjRnoBk9Pou7zhQFbA2+FRQsZNLT7f/cLFHXFcxfEainCD1jSejAYwVx+wKHpSyUxbWhz3MZnAm
	apvK5beLhtv758Du4knfwe4TMk5irUKsoC/8qRhXhy8JvBz/pfQKxPl8t/mNyJSYmDA6GsKwdJM
	YkDpDMUqItICvfq69GKm243o6Gf+OfLxxSiu6V7vdBcB5GuQ6PLswudefH0seMU9GW0w9rRq1IJ
	YR7RUuMrKKC0RJpMsTR7LL5dQY05ZlMZVfkaw2iWE/9Reda3eCW/7BumK1Rk49+tRwIDZfWENfQ
	+0yXwAHC53QqEmfXDCkO40JSRe2O4CFnORX7J3Sxr8H/rFzHP1tDWz6BKw5i1taYbATWVWpLifa
	sADoFKU/jGw6R/7iuzKC+iNzmaUZSaOeTbBE7j3COf/rcUKC5dJIPH94ugjFPpEh91UVvhFiLT0
	zARqcsJVFrf4P4iOL3oJUzGHT3sq0L9RH462oyTgZdKtlceWq8RftH3xIPuU/+dw5qI4ik+T3Mr
	iMe+/yq+hxaTo+LD1HHgCEvW9Rj5rQAg1QFIAWVZUo384XPmrSTU2AqdEJNsfn2sibfaqmdgWk4
	5ps4z359tVUgQHCY2zeC00z1ohPOr2y18JZJ3vml9ev2fDmKfWSDNQMPsU0xvE0/oSeda5oj5HE
	56Ld1WHPnz3
X-Received: by 2002:a05:6512:6191:b0:5c1:4974:c15e with SMTP id 2adb3069b0e04-5c55af20255mr331086e87.52.1797498028929;
        Thu, 17 Dec 2026 01:00:28 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5400dea38sm1676733e87.0.2026.12.17.01.00.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:00:28 -0800 (PST)
Message-ID: <8a1d9c6a-40e4-4d36-b061-ddb4a42e04fd@gmail.com>
Date: Thu, 17 Dec 2026 10:00:27 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <739141f9-f14b-4211-81c0-908887726ba1@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <739141f9-f14b-4211-81c0-908887726ba1@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 13:24, syzbot wrote:
> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition of
> the sb_writers lock on the same superblock. Because configfs attributes are
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
> 
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or block
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(), and
> rc is explicitly set to -EINVAL if the opened file is not readable.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: <linux-usb@vger.kernel.org>
> To: "Andrzej Pietrasiewicz" <andrzej.p@samsung.com>
> Cc: <linux-kernel@vger.kernel.org>
> 
> ---
> v2:
> - Replaced workqueue deferral in fsg_store_file() with kern_path() lookup,
> early S_ISREG/S_ISBLK validation, and file_open_root() in fsg_lun_open().
> - Set rc to -EINVAL in the !FMODE_CAN_READ error path in fsg_lun_open().
> - Updated commit subject prefix and description to describe the recursive
> sb_writers acquisition, key call chain, and updated fix.
> 
> v1:
> https://lore.kernel.org/all/dba5bf38-fc4a-4f36-9069-397e269115ce@mail.kernel.org/T/
> ---
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index 75831f2c7..aa0b70f7f 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/namei.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  {
>  	int				ro;
>  	struct file			*filp = NULL;
> -	int				rc = -EINVAL;
> +	int				rc;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
>  
> +	rc = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (rc) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return rc;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
> +
>  	/* R/W if we can, R/O if we must */
>  	ro = curlun->initially_ro;
>  	if (!ro) {
> -		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
>  			ro = 1;
>  	}
>  	if (ro)
> -		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);
>  	if (IS_ERR(filp)) {
>  		LINFO(curlun, "unable to open backing file: %s\n", filename);
>  		return PTR_ERR(filp);
> @@ -206,10 +222,6 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  		ro = 1;
>  
>  	inode = filp->f_mapping->host;
> -	if ((!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))) {
> -		LINFO(curlun, "invalid file type: %s\n", filename);
> -		goto out;
> -	}
>  
>  	/*
>  	 * If we can't read the file, it's no good.
> @@ -217,6 +229,7 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  	 */
>  	if (!(filp->f_mode & FMODE_CAN_READ)) {
>  		LINFO(curlun, "file not readable: %s\n", filename);
> +		rc = -EINVAL;
>  		goto out;
>  	}
>  	if (!(filp->f_mode & FMODE_CAN_WRITE))
> 
> 
> base-commit: 075b74841bd0065a3bda3440873c747938e69b68
#syz upstream

-- 
Krystian Kaniewski
